Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804064;
	b=PwicrBm0PViCK1NUPlgOxCiZWYQcHGOBtAfQkJ7maHP3L4fTt9RGkpoN5hvZPJPYMMIC
	 yk+B/aZ0Zq4o8dXhL2kqkBxAIrs73qVG/GSrUWNDB//sq9jJPIfegDBrcKvehbtV0ONh/
	 wtehhGBpeeCokP7Xl/TMAq5T5zAmebNmEm88/DpiHm+SXG/WIlTDGwmmXU5yJVadFsX1c
	 lNjDrjfBXghQ42NOOCC2eGWmjWpICjAgPxiIulH/W3Ncz6QF5SIUPWudxfDe0R4cXYHJL
	 Jwb7LonJBRy/4N7u34Ry6GsHgftcfDpGZI5DfraFRvRPrVgKnhgCj0b54naaMwJdx+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804064;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=U/ooRPztIruZYZVbIAarq41m8Sz8qADSZcfS7W49Yyc=;
	b=0I/OnKIqGfKkEH9bRqBO4i6kj++JgkSEwh2CqEPRocmwJe1aJTQMtsaJ6WaSGr8A9czD
	 6h/n2mIm6U2GZnv8OggqHWi2SuJmU6rs54MmC9XGcJodx8CXWjANOB/XDoU82pCJWO3RE
	 63ObFslHGUKahd7jEUJ5TvOApxVLgOFMfFcN6PuPUFAH3CM7PXoRPrttgOiMPRWs3qXjm
	 uWvvKAFnmtW3OVA/vsF1Ri+vpoF4wK+DS0lkXJ7V0rcKaI1vhtmMHduiq53fO9m/15oDD
	 +WeB+yLCxh6ccPlfmoxqfBSo9VoG8Ru85oj73U3zHn1qEbTbgLcV2zULmVcpteOqUbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A341606A330;
	Wed,  9 Dec 2026 08:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A341606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id ADFB968D0A; Wed,  9 Dec 2026 09:14:19 +0100 (CET)
Date: Wed, 9 Dec 2026 09:14:19 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261209081419.GA26497@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org> <20261208073749.GC29399@lst.de> <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 04:12:47PM +0100, Andrey Albershteyn wrote:
> On 2026-12-08 08:37:49, Christoph Hellwig wrote:
> > On Mon, Dec 07, 2026 at 09:21:37PM +0000, sashiko-bot@kernel.org wrote:
> > ...
> > > >  	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
> > > >  		fs_bio_integrity_alloc(bio);
> > > >  	bio->bi_end_io = xfs_end_io_read;
> > > 
> > > [Severity: Medium]
> > > Does unconditionally setting BIO_COMPLETE_IN_TASK right after this add an
> > > unnecessary workqueue hop for fs-verity reads on non-integrity storage?
> > > 
> > > When IOMAP_IOEND_INTEGRITY is not set, bio_endio() punts every completed
> > > fs-verity read bio to bio_complete_wq (which lacks WQ_HIGHPRI), where
> > > xfs_end_io_read() only enqueues fsv_ioend->work onto the WQ_HIGHPRI
> > > fsverity_read_workqueue.  That adds an extra kworker wakeup and context
> > > switch per read bio and exposes completions to normal-priority scheduling
> > > delays.  Since fsverity_enqueue_verify_work() and mempool_free() are safe in
> > > atomic context, setting BIO_COMPLETE_IN_TASK only when IOMAP_IOEND_INTEGRITY
> > > is set (and using bio_complete_in_task(bio) before iomap_finish_ioends() on
> > > error) would avoid the extra hop.
> > 
> > Yes.
> 
> I already kind of had this but [1], not the case anymore?
> 
> 1: https://lore.kernel.org/all/arJ1KAvP-4fWVvzW@infradead.org/
> 
> I will fix other issues

From a quick look that discussion was all about the offload queue,
not the allocation for the ioend.  The offload looks like it's been
taken off just fine this round, but xfs_get_iomap_read_ops needs to
return a different iomap_read_ops that points to a different bio_set
so that there are no mempool allocation deadlocks as well.  I didn't
think of that earlier.

