Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237151;
	b=hc6b8jTGb2dHRX48B73YTkuCLvjVRDVKbdAXpJ5cbDZ7wprI5MKafMn17fR3o/TQKQhn
	 Ct9wkzBIX+k99o/luBbi5XYU+cmQKD1NP5r/cfMKLpmMse2/mBNKmwYMho1K/j1L04wF5
	 HGfs8nfX9JEi01GT9nPj2MJr3bkmoRljquoQrKIsAjmqwTmIG2xQxgVKCICfjbe6mQF88
	 bWCrdWwIOGwuxi7DET1lf22hapzfuMw2/6FO0nMCaKHAF1Myw9Ik261k6iZnv6puVj0Pr
	 yLJ9CMlmbG82jrtj9X1182DN8q7NKzvdBqFz/f3WwW1WPPQctzsDJaHayZC1rawIz7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237151;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=sXyS9kI71cq1DxaK00E1ji6Ukh2sJB0WxrMBKKLq6Lw=;
	b=gnluwfF+2MVkBi0YAYRmh+u9phSqKVcM/PcW2N9xpy2izr2gmjDKGZNUZnlsCHi+4IB6
	 K38LwuRZfM92cBUvwPzCvjtsBZhoVoiEEmeyPzQW6GWMlLPcFbDz7ftOCQHNi1VfCHCtp
	 ZGiCvqidJA0jzdrvJ8xugsGE9+2+i3bDBbAOGSi1DJrixxHgsVrumz+lL+J0JSVUdfb5n
	 gIj3NfWKJaQeJum5QUGQyjg9uWf+OGEQhfaJKe7dYueQdSSDNf4v28MOvStA04VWI3f95
	 3xcSx5hkclrPgDJDLj7tYitgWANOSbrjShWIQhpwRgoQgDs7cZNo5mwPU5VYP6ASW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82949606A327;
	Mon, 14 Dec 2026 08:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82949606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 366A668CFE; Mon, 14 Dec 2026 09:32:27 +0100 (CET)
Date: Mon, 14 Dec 2026 09:32:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [PATCH v22 22/26] xfs: add fs-verity ioctls
Message-ID: <20261214083226.GC9272@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-23-aalbersh@kernel.org> <sashiko-outbox-264766@kernel.org>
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
In-Reply-To: <sashiko-outbox-264766@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:16:09AM +0000, sashiko-bot@kernel.org wrote:
> > +	case FS_IOC_ENABLE_VERITY:
> > +		if (!xfs_has_verity(mp))
> > +			return -EOPNOTSUPP;
> > +		return fsverity_ioctl_enable(filp, arg);
> 
> [Severity: Medium]
> Can exposing FS_IOC_ENABLE_VERITY race with pNFS layout commits and persist
> a stale desc->data_size on disk?
> 
> A pNFS client can hold an active write layout while inode->i_writecount is
> zero, so deny_write_access() succeeds.  enable_verity() then snapshots
> inode->i_size into desc->data_size and computes the Merkle tree parameters
> before locking the inode or calling xfs_fsverity_begin_enable():

Yes, this probably needs to break layouts.  With the inode locking
in the core fsverity code this would need a method if we actually
want to break them, alternatively we could just refuse the fsverity
enable with an outstanding leases.

