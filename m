Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236877;
	b=3wEAmAd6l4/Xz5YnFVnH+bAnEl5av670MJsT4V2UHODvbB6mbh1LiU0IjVeTQMkE699w
	 w8yXCD6Lh8J47aXcEj63S89YCdNADr++i2yogt3D8ctkEr4I/ofNZcYPlY8m3UupHV8CB
	 0eBf8SjNqa+HPKXuh+qYcsOqJYvDso5Ehudhw7pv2gxciIUYnSQmrC3puesFei2d/6+0f
	 gcI2UvSAbLC3IRMNk4hUjrlyKP5JmI8dE6Kh0Hni1hmO3l93ODAj8AkqW6etXmYX6zi0j
	 TQ09FsDw/QGwsoUYVXLS8eoFR22DEPDxV15BFBSrojWPbusytoGBUcAuDontd4qj/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236877;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Zs/oJBmYNJ+1+o53A7jyeis06TetFfsRm/2vTXOuJUs=;
	b=M5/x/YtgUM2WXlHdrWk9hiI+Opp2s0BlBVE2SLPT9Lncf5wByLpAz2qtr3CCPoz5bnNU
	 0esbIov9zTMR2a5f5DVMY7zzudX/I4A8Jxes6XVLbHt9uzdQ6tUDh6PAWpLk/RJm9qoda
	 alHpNWMu5wmYDjBy3S1pW8PdIcuJ1uic90XzEP1Mjm+ryl7q3fUBZG+v7LwEmplei6wNx
	 YWisqBUGCH2omPnVo4cLPbxnqjJhXpu1oo/d7eW6/pAh2KphUTv4loByYkO4znTRjGI7w
	 MAzUGQ1XKXLa22BkbtZEkL8k9TeM6jPjO7jt7wjaMIyx1w6Zk0hqq2ZyqgRjjFBKvFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7062606A327;
	Mon, 14 Dec 2026 08:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7062606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9288268CFE; Mon, 14 Dec 2026 09:27:53 +0100 (CET)
Date: Mon, 14 Dec 2026 09:27:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 17/26] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261214082753.GA9272@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-18-aalbersh@kernel.org> <sashiko-outbox-264767@kernel.org>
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
In-Reply-To: <sashiko-outbox-264767@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:16:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] xfs: xfs_fsverity_exit() destroys bioset without draining
>   read ioends
> - [Medium] xfs: TOCTOU race in xfs_get_iomap_read_ops() bypasses
>   xfs_fsverity_bioset
> - [Low] xfs: use memalloc_nofs_save() instead of GFP_NOFS in
>   xfs_ioend_submit_read()
> - [Low] xfs: redundant fsverity ioend mempool instead of bioset
>   front_pad

The complaints all look kinda valid.  I started at the code and
I think we can do much better, but with invasive changes.  I'll try
to find some time this afternoon to come up with a draft.

