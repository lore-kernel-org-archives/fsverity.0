Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715319;
	b=41iTReex4s9ScKdP9iwoo3fGxpkp9h7C50h5ZKPKS+dgZyrocdY8fH910/CagXmqqpY4
	 ToKidBGsnKeTQh3rnnMnbNbhokACEiipIpO4xeSoamTRluJCEWOToiyJMq+uC5gTeIhBG
	 N5Ykaijn/kvAfS1iWAocdhzuWPAJ+sXcY+tyqPw2Kcv2tJSYeWEVhaFo8x8uodkSq9F4d
	 vMoMamgaYrW+awRAymdFPN/hDkit0AD6QNfoqeTSZRtQyeA3wFCZcsSW8EmcoUPcbD90j
	 lFl67x090rJ/6BwHywVr9VHNeqTEsG7snVw6q2SGdry+ZF/cI/6IxJ/xTQD1/ZreD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715319;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=sVZ6gJLTDC01twHF9eJ+St23tTUDlHx+dz/gPPJU3yw=;
	b=X6XnM4HaghIaFehmxq4N3nAB0j6sOPssbW6pG6WWGTTGDaF4Ek225S5PCLtqYY/Z31k9
	 IM7oY09HaW/TT0zrZQ1Lvv3JfD9Ib/1sc4kDHh8XZzBhp3abKi3h0gPoHyQA4pTryPYNb
	 ZtHLc8qCplitNiIncWjW/4kBOL7nGaZRBqjybAPicGTZO6IAIRnVMMFOqzYYevWBV8LgP
	 5WTZWZkOwMkBz/96DY/HcfvXLdNdNzWeyWlDmB6h4NsbBRD3QM5VnfRrHhQ1wwjq0EV3i
	 KcZiNDpxOxbxQJYBWLZNkLvGuqI+aFQ2U9179rNmU4eOzEbjwZ8dMVWIBTG34u2dlfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C009606A31D;
	Tue,  8 Dec 2026 07:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C009606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F038F68CFE; Tue,  8 Dec 2026 08:35:14 +0100 (CET)
Date: Tue, 8 Dec 2026 08:35:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com,
	Christian Brauner <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
Message-ID: <20261208073514.GB29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-13-aalbersh@kernel.org> <sashiko-outbox-255084@kernel.org>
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
In-Reply-To: <sashiko-outbox-255084@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 08:57:50PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should xfs_fsverity_metadata_offset() live in kernel-only fs/xfs/ rather than
> shared fs/xfs/libxfs/?
> 
> Files under fs/xfs/libxfs/ are synced with userspace xfsprogs, where
> <linux/fsverity.h> and VFS i_size_read(VFS_IC(ip)) are kernel-only and
> headers do not include xfs_platform.h.  No libxfs code calls this helper, and
> xfs_verity.h does not use anything from <linux/fsverity.h> itself (leaving
> fs/xfs/xfs_iomap.c relying on it transitively).

I guess you already did an attempted userspace port?  The above does
sounds sensible to me, as <linux/*.h> includes are a major pain for
libxfs resync, though.

> [Severity: Medium]
> Now that xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY, can
> iomap_read_folio_iter() mark uninitialized page-cache folios uptodate on a
> hole when ctx->vi is NULL?
> 
> fs/iomap/buffered-io.c:iomap_read_folio_iter() {
>     ...
> 		if ((iomap->flags & IOMAP_F_FSVERITY) &&
> 		    iomap->type == IOMAP_HOLE) {
> 			if (ctx->vi)
> 				fsverity_fill_zerohash(folio, poff, plen,
> 						       ctx->vi);
> 			iomap_set_range_uptodate(folio, poff, plen);
>     ...
> }
> 
> When opening a cold S_VERITY inode, fsverity_file_open() ->
> xfs_fsverity_get_descriptor() reads the descriptor via
> fsverity_pagecache_read() while fsverity_active(inode) is true and ctx->vi is
> still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> overlapping the Merkle tree offset, those unzeroed folios are cached as
> uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> fsverity_read_merkle_tree().
> 
> Adding an else branch calling folio_zero_range(folio, poff, plen) when
> ctx->vi is NULL avoids caching uninitialized memory.

This does sound reasonable.

> [Severity: Medium]
> Does keeping i_size unchanged for IOMAP_F_FSVERITY writes cause
> xfs_ioend_is_append() to misfire on every fs-verity metadata ioend?
> 
> Because fs-verity metadata lives at offsets at or above
> round_up(i_size, XFS_FSVERITY_START_ALIGN) and i_disk_size stays at i_size,
> xfs_ioend_is_append() always evaluates to true for metadata ioends during
> FS_IOC_ENABLE_VERITY.  In xfs_end_ioend_write(), every completed metadata
> ioend then calls xfs_setfilesize(), allocating a tr_fsyncts transaction and
> taking XFS_ILOCK_EXCL only to see xfs_new_eof() return 0 and cancel the
> transaction; xfs_ioend_needs_wq_completion() also needlessly routes
> non-unwritten metadata ioends to mp->m_unwritten_workqueue.
> 
> Clamping the ioend end offset to i_size_read(ioend->io_inode) or excluding
> fs-verity metadata offsets in xfs_ioend_is_append() would avoid this extra
> transaction and lock churn.

The latter does sounds reasonable to me.
