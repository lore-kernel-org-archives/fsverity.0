Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801429;
	b=fS/YGJX4QLGb1Aajiw9BvVGEIWMstS0PBKpluZL/qkfpdwMs29WHCLysMf2llubMm4mf
	 hh//xrFcRqPzEo1hUVeohOzgcx5uwb6necviMnMdnCypVfP+FxLXyWOAzp2E9BbgkkVGg
	 4MNN7a9wgTHz8b1W/rjUlkqSip7Mz9vKpmR/T8q+Vwf/Fbw1/kEYVNybCuvz2IG1esNRp
	 ar31ANkWeUe8u3e9hGL/1eyTJK+GdFVNYfC6P9Hx7ByYkdYoavPFNC2gtHYp57+gElpia
	 7zQv3RDUa9Qk3Oz/PtXwaaIWhJHXNkiXa7evo7Xff65Oy+dLnuCs0uLajrsik0MeQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801429;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LY8KCwCiLncQXlYn1Wgb2iIp+UzuF7hH3qcMQED4v9E=;
	b=1yehJ6wB1zRO8a7aWhiBVi0XSxFrSzEJX5sUXA2kPKCZlEyqQV1GmEAyORz5XtfeQBq4
	 wNzq+RT5mvIyFyw6Us3ceLe0OvqiL8CVCJroPGFEWlvg18z5lVHPJWlJsrvHkXCZ0H78t
	 Cvan9Ja60So0Dwx9TbZVELxBDK+uVAwSrpJ6QuU99VRZFs9m0NRTrUg7l2FuMT/ECVeVY
	 AGIFiFspoTCmpA/WiK1mX9OS4igFY3Ug9nwA2fLrCbZ83wdjHpxmh3yNA/8hP1RMB/3Hm
	 VG4KWpUt9uXz4XZ5U4XaV7hsdYW47f7tvzb07d6oA8QXVIKYeLyb/vy6kjrlbiA2aYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B003606A31D;
	Wed,  9 Dec 2026 07:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B003606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0450768D0D; Wed,  9 Dec 2026 08:30:24 +0100 (CET)
Date: Wed, 9 Dec 2026 08:30:23 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com,
	Christian Brauner <brauner@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
Message-ID: <20261209073023.GA25258@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-13-aalbersh@kernel.org> <sashiko-outbox-255084@kernel.org> <20261208073514.GB29399@lst.de> <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 11:53:59AM +0100, Andrey Albershteyn wrote:
> > > overlapping the Merkle tree offset, those unzeroed folios are cached as
> > > uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> > > fsverity_read_merkle_tree().
> > > 
> > > Adding an else branch calling folio_zero_range(folio, poff, plen) when
> > > ctx->vi is NULL avoids caching uninitialized memory.
> > 
> > This does sound reasonable.
> 
> I don't think it's real. Sashiko is correct that we can mark these
> pages as uptodate, but I don't think ioctl() would be able to expose
> these to userspace as we need a valid fsverity descriptor to
> complete that ioctl(). Which we would fail to get when opening the
> file for ioctl().

Ok.

