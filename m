Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715474;
	b=bY3Lr8wEZfOLdUASzPePVqcc+c4m6x5cpwoYBw1OooHbYneTbruxTlKTBRiMxQdobzKm
	 Xs1wEhRPmS2ZUjyrzqIDh+ew8QL6MnZIGc50m9wVx1PD7oG6eYVr/red726mXawx/XACD
	 ss9HCMwMniaE28a1QjEGxm2UO0Fjd3UfsrlGG0xZqrvXTAtX2rTOD2xJRUsU1qLCQ/R89
	 p/9cIxmHe/y0r4dmq/WfcIFtUmmFnuY+lkHDpUhxAVFhbOVT/ZWsCat97zf4o6mAjUuwS
	 0sJFPLE8VdqqgjBV2fVE73hWuQ30iFl0XfA5B0qTwpfFBJen6m7q24kMkrnSHqNafdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715474;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=rhyl7JmJpBN2AYOfnBCNUYhfVxuzohfD5YNNEchAPMA=;
	b=N//zbTZGAZo+rwWyVGEm9BzwaL3PzxNbx8wikqsc6EJgdcAfS6CLCPduVu6M50YZzM4r
	 otXQ4ZIrEsX4MeC2VR+kzeB7lXPZ4xN7lXdutulZLVw57mWHdo45K4Gk6xDbiokAjTri3
	 lfIWKvHXNuX4GT5eIvDo/v1BKvVy+zy9zlHrmqSM7ZgaSscs8Jqzr0nh4E7BPW1mEU6kj
	 vZ72R03hQi8EjidRYSYOnTN3cBfY6Ys1qwiSpZD2HIDcnClaHIFlnIjgdKCHfUeQR2Nfb
	 nU674RdJ53LEKNrSYrxlk5VcWF6oZHgdYBTFIYCQ4dzJ/r954sPT7FR2g4F4IEKE9wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1E6606A31D;
	Tue,  8 Dec 2026 07:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 53F7568CFE; Tue,  8 Dec 2026 08:37:50 +0100 (CET)
Date: Tue, 8 Dec 2026 08:37:49 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261208073749.GC29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org>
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
In-Reply-To: <sashiko-outbox-255149@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 09:21:37PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can sharing iomap_ioend_bioset between file data reads and
> integrity-protected Merkle tree reads deadlock under memory pressure?
> 
> On a block device with bdev_has_integrity_csum(), xfs_get_iomap_read_ops()
> selects xfs_iomap_read_ops (backed by iomap_ioend_bioset, 32 reserved
> entries on 4 KiB pages) for both file data reads and Merkle tree metadata
> reads.  Completed data bios stay allocated from iomap_ioend_bioset while
> queued on fsverity_read_workqueue and throughout fsverity_verify_bio(), and
> are only freed afterward in iomap_finish_ioends().

Yes, this sounds real.  Looks like we need a separate bio_set here.

> > +	if (IS_ENABLED(CONFIG_FS_VERITY) && fsv_ioend) {
> > +		ioend->io_private = NULL;
> > +		if (!error) {
> > +			fsverity_enqueue_verify_work(&fsv_ioend->work);
> > +			return;
> > +		}
> > +		mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
> > +	}
> > +
> >  	iomap_finish_ioends(ioend, error);
> >  }
> 
> [Severity: High]
> Does enqueueing fsv_ioend->work without calling fs_bio_integrity_free(bio)
> deadlock on fs_bio_integrity_pool and integrity_buf_pool?

s/does/can under worst case conditions/, but yes.

> >  	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
> >  		fs_bio_integrity_alloc(bio);
> >  	bio->bi_end_io = xfs_end_io_read;
> 
> [Severity: Medium]
> Does unconditionally setting BIO_COMPLETE_IN_TASK right after this add an
> unnecessary workqueue hop for fs-verity reads on non-integrity storage?
> 
> When IOMAP_IOEND_INTEGRITY is not set, bio_endio() punts every completed
> fs-verity read bio to bio_complete_wq (which lacks WQ_HIGHPRI), where
> xfs_end_io_read() only enqueues fsv_ioend->work onto the WQ_HIGHPRI
> fsverity_read_workqueue.  That adds an extra kworker wakeup and context
> switch per read bio and exposes completions to normal-priority scheduling
> delays.  Since fsverity_enqueue_verify_work() and mempool_free() are safe in
> atomic context, setting BIO_COMPLETE_IN_TASK only when IOMAP_IOEND_INTEGRITY
> is set (and using bio_complete_in_task(bio) before iomap_finish_ioends() on
> error) would avoid the extra hop.

Yes.

> Flushing fsverity_read_workqueue (or draining in-flight fs-verity ioends)
> during unmount or exit_xfs_fs() would prevent executing unmapped module
> text.

Yes, we need that.

