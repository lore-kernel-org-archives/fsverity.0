Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715990;
	b=yWMMtkg7DTnwAl/FUvgTleY52cqlO4bjcxLjoQPUtGjjiKIvsot5yls9UHgd10bc+GxQ
	 piwgK9QBhpe5HBi2ZEB/M/T1PIvxrei6BArQEL/M6vWHbeQk4PiNMPbl4di/rfNCLNpkJ
	 niXwR6tJJk1ccloilMnnl90ZL1bvqnstdxGtmGTu8PCftXUNwP59l8ouE0MC61gg0vF78
	 WIKOACB4KNGrgy/kACq6ogZulKqOp7Wwqsr6xzP6O5RU8lh+rRWldY+zaAnSOZrHD4VGU
	 mkMXLmagRX+bpApBMgDkTSQ6mUdtV4R8KKCeUCITeYbUqG/3R7UoLhC03AhSxZmwp8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715990;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VFnAMEc1YIKRKZ7fxo3zZn/pnEvHB1I5all4+4OTh0o=;
	b=XVa0IHBHxlVNbwQJnn+VnYUUhgAXyDh0LyygXInyRcl7FYsrZpP8rFBwwGeptjsaMU5k
	 84VdesNPrncHTsG3AcifKXoEdsbBuwUJPs9EuVKZsHToefjsFyO5lcd0xaxYxxs5OQ1iO
	 dp28JY8wgLFgiZWVTIDvVG+mtGj1nwW6CZ5L1EVMZ7sza6V1h9dNxowYBSsQaBkHaJ1yu
	 XYKhb9xg4BJ4yxcUQPgrnWp51SR/uNTJjJhlW4o4AKHhy7OUAx7i9rhqL6+XeyTZ+mu9c
	 BuJitYP25TGSRMC55f4NGq0Ji5DlORgMT0pKSiRexyz+qWQV6ZOlPMQAC2UmTCBcrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E14C606A31D;
	Tue,  8 Dec 2026 07:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E14C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3324468CFE; Tue,  8 Dec 2026 08:46:26 +0100 (CET)
Date: Tue, 8 Dec 2026 08:46:25 +0100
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
Subject: Re: [PATCH v21 19/23] xfs: add fs-verity ioctls
Message-ID: <20261208074625.GG29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-20-aalbersh@kernel.org> <sashiko-outbox-255360@kernel.org>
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
In-Reply-To: <sashiko-outbox-255360@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 11:10:32PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can pNFS block layouts race with FS_IOC_ENABLE_VERITY or bypass fs-verity on
> XFS?
> 
> xfs_fs_map_blocks() rejects realtime and reflink inodes with -ENXIO, but does
> not check fsverity_is_building(inode), IS_VERITY(inode), or
> XFS_DIFLAG2_VERITY.  During enable_verity(), inode_lock() is dropped after
> setting I_VERITY_BUILDING, and xfs_fsverity_write_merkle() performs buffered
> writes and delalloc reservations past EOF without XFS_IOLOCK or XFS_MMAPLOCK:

Yes, we should probably add the fsverity building check to
xfs_fs_map_blocks.

