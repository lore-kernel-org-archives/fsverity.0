Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714377;
	b=sh5o64Z4UicY2g542pGIy1/y8qrdjJ7c8L/i7FVULqmfiV67k4FCKu4nKS0ZORPsTdta
	 Vg2d7p7H2Zalqx8DiR/QzxTeK0aYggYd2E2v4+aDBZ3G7LA3QeWQvb4pxJO82UKcfGRrK
	 aAyl7Fbraw+n3bgz78VnkD6JL99q/WjYhw9zhog5YUa5TOd0ez/hN9CMRRZIkLCfye5bZ
	 BEFI67MpYOp7xBvOKs7o/SputhAm05u/mQydu6yqinWPiz6X40jAN4CtFY6SrxP9zJ0yX
	 z8x8UY452TEnCPci+exctAVm7CeBu6FMFkAOMopx6TComYO4t9y1hiin/bNjxgTjzHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714377;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=+NQXek3HTT80NCwUjiOjMXnlKRKjfcxVCjMMh9rHUl0=;
	b=rULy0BrMemiGQ9ImzlSu91B3szf/sogZFV0XPpdhaet0vtpJtVFxb1IgQLm/MskFMBMC
	 CsTdXfHBnMgq0QeZdz/cefFHdvmvFW2+tFueNBBUHzLrU3FFcIXxkkx/2QGtVevxNGZvk
	 zWePQJyXVKFn4MjqhfTQS1g91HEwODLGTMeZVXYLSKirUMNFyu9kUOXOorJJkiWyyOnbi
	 OApbtpb+RwOOe71pHXjzo+1MnqLB/5ZvZDOqkB92jg+6jEKX70k0tkmxGLppfFINwyj8j
	 R+9CKZTyHlNWOlbhqgMUs8c3mzOOwQlNbirbPHUtpwHNllmeH/HjlqPF1Y9nO5a59gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AFD606A31D;
	Tue,  8 Dec 2026 07:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80AFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2EBA268CFE; Tue,  8 Dec 2026 08:19:33 +0100 (CET)
Date: Tue, 8 Dec 2026 08:19:33 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 04/23] iomap: use fsverity_is_building() to check
 for fsverity IO
Message-ID: <20261208071933.GB29145@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-5-aalbersh@kernel.org> <sashiko-outbox-254790@kernel.org>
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
In-Reply-To: <sashiko-outbox-254790@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 06:52:24PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] iomap: missing Fixes trailer for stale iomap flags check in
>   writeback
> --
> 
> commit f117f7c70fad9ff971e5376bee1621d2d414e302
> Author: Andrey Albershteyn <aalbersh@kernel.org>
> 
> > iomap: use fsverity_is_building() to check for fsverity IO
> >
> > Recently, inode gained new I_VERITY_BUILDING flag. This flag indicates
> > that inode is undergoing fsverity metadata construction. Previously, it
> > was indicated by stale iomap flag on the IO, now we can check the inode
> > instead.
> >
> > Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
> > Reviewed-by: Christoph Hellwig <hch@lst.de>
> 
> [Severity: Low]
> This fixes a bug in iomap_writeback_handle_eof(), which checked
> wpc->iomap.flags before iomap_writeback_range() mapped the current folio.
> Should this include:
> 
>   Fixes: 63e242afa466 ("iomap: introduce IOMAP_F_FSVERITY and teach writeback to handle fsverity")

Yeah.  Not really too much of a fix as the code wasn't used yet,
but the tag does seems ok.

