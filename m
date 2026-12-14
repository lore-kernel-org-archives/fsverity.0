Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234483;
	b=1FjaQzcy0gm60VlOgTGjnr+LsRM6//Gw3VHkdBTFq+IRg85/Jh+ZfUZ5l8j273h6Z1cH
	 QnjKtf7WicJeXCtpNT4v+bCCrHxGWn3hWjbSZB7OTU+2ckYzVKRP1QtjFwqy4k6spzVXj
	 V+VG2UERTOeEwGDjRlD2t5sfIU3LfvebdehPyMq9rzeTnItZrB6Ju/jb8sfQGdK2TeeaF
	 lsrKEwQHwqA0v1YfLr8VGEMqQ5szSuY+5wfn42iR6IhXiFD5FRYjU1s9zbVDWc4gwUfFm
	 fiC/qiGzmO6/e365WFwbjpV40v6oLwV1jJjYbMlKHQL9kb3imD6PUZYYZqQ0pt/O8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234483;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Aq9bXm+A93OnMNDNzp7nDiCOUho1whz1xy/3ZHaitrY=;
	b=xdKs8Wc6HQzOjp7X5G0x1XOF662UJTSAj230Mt1z2oMLeIeTRT4IsM8Z6e7ylL+5ww2A
	 TpnOk2Lww5SZXXqwncDOyxu8O4UIpEbKX7sYuEppbmcni91IgYSenKVjxd5R5OLMZcKoj
	 UktnVZtohTVIAiJ7cc3ogQowMInlWv2o+WWY34ybf38s0Y7fOiLzmRti0IJ/K0dwypi9f
	 lmbM2XSNhpC+zC/67Rz8+bkWCHCCLX+e74o/IoPZHVoxGYZPNfzA0VtcLU2L7PkWqnPAO
	 ioR1BzyzW5li5Z7EQOoWTSQATMO0l/7LzMjTv2VqsIAWDaBj3qhUPo7aPl8YuoL+QMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD68B606A31D;
	Mon, 14 Dec 2026 07:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD68B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C320668BEB; Mon, 14 Dec 2026 08:47:59 +0100 (CET)
Date: Mon, 14 Dec 2026 08:47:59 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Message-ID: <20261214074759.GE8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-13-aalbersh@kernel.org> <sashiko-outbox-264764@kernel.org>
X-Mailing-List: fsverity@lists.linux.dev
List-Id: <fsverity.lists.linux.dev>
List-Post: <mailto:fsverity@lists.linux.dev>
List-Help: <mailto:fsverity+help@lists.linux.dev>
List-Subscribe: <mailto:fsverity+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fsverity+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fsverity+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-264764@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:14:51AM +0000, sashiko-bot@kernel.org wrote:
> > + * fs-verity stores the Merkle tree and descriptor in the data fork past EOF,
> > + * so reserve half of the signed 64-bit file offset space for them.
> > + */
> > +#define XFS_FSVERITY_MAX_DI_SIZE	(LLONG_MAX >> 1)
> 
> [Severity: Low]
> Should XFS_FSVERITY_LARGEST_FILE_FSB() be defined in xfs_format.h when it
> depends on MAX_LFS_FILESIZE?
> 
> fs/xfs/libxfs/xfs_format.h is a shared libxfs on-disk format header synced
> with xfsprogs, and nothing else in libxfs uses MAX_LFS_FILESIZE.  Because
> MAX_LFS_FILESIZE is a Linux VFS macro dependent on word size and PAGE_SHIFT,
> it also diverges from XFS_FSVERITY_MAX_DI_SIZE on 32-bit architectures.
> 
> Moving XFS_FSVERITY_LARGEST_FILE_FSB() to a kernel-only header, or defining
> it in terms of on-disk constants such as XFS_FSVERITY_MAX_DI_SIZE, would
> avoid pulling a kernel VFS macro into libxfs.

Yes, I think we want a xfs-controller constant here, and have a
static_assert it fits into the VFS constraints.

