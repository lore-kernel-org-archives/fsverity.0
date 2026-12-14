Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257892;
	b=BN6Dg5yYjoWL506OyVyQMEG83SDvfQkUcVc7a4n4BkndEOHfNNMkM59NXxhlqPUabhwH
	 7Qq4uZN8JTkB2+v+aDVVOfpO1o521fQ2vzK4MOAF8tgGgjBR7lDxWvIzxdX2G6YOUTCuR
	 y3bZu00ONjx4ftlKrKpfNtczlm28BtgGO6eSolmRyL0PThgeLurETZY+o8dPm8uzqEt7c
	 2aXk3OalJ5KBxMqAAhPC9dmISTBor0Fa2392RnAyUjQ8C9ZxGH+kZN5ZzKgp/k8U41FPH
	 eRKK9Zrv7JtUZtcGHBxRnkcvbIJVBS0LFz3L2OftOXPhTYOUAZdrDwe8wNKXItuEsKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257892;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=0D5XM0wx8NFB2CeP9cI48dsCt1nlszOVfcJ/cmT/ycg=;
	b=d+5y39TAM9e1M7dr5uvQFLQWI1EgYNCgRV9dyzByISQdYxzjpStOiwqirY7jEBN61wxC
	 vKcHCEVsEj8+zcH69p5zWF5DtNch8pDRmrX1DjNiKAYS8/dJ50guu8/a4nT2y/PqU4ld9
	 dFfF4a5Zl08CBU6F+RcH91gtLM+NMIhlcMvs6kEdC4EIeFPT1w1TjxgiusMatf55Tkc3U
	 WWWl8qc59f2FAsqrTNWMO6by0cRHNg09ChGn5RUfFSr/aFVCiFLxN8/CygOJ9a3J1R5ck
	 r4WcBHDiJeX1pOABSXbehPi19B22p4LWQ3mZ013BA5QQrdyXyyjbxGtu4sg7G03frrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DF0606A682;
	Mon, 14 Dec 2026 14:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DF0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B01E068C7B; Mon, 14 Dec 2026 15:18:06 +0100 (CET)
Date: Mon, 14 Dec 2026 15:18:06 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Message-ID: <20261214141806.GA32380@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-13-aalbersh@kernel.org> <sashiko-outbox-264764@kernel.org> <20261214074759.GE8589@lst.de> <ax_HDrws2kG5qDfv@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <ax_HDrws2kG5qDfv@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 12:25:53PM +0100, Andrey Albershteyn wrote:
> hmm not sure I'm following, why do we want xfs-controlled constant?
> 
> The XFS_FSVERITY_LARGEST_FILE_FSB() is runtime check - how big of a
> file we can open while having enough page cache space for merkle
> tree to fit.
> 
> The XFS_FSVERITY_MAX_DI_SIZE is the largest file size XFS supports
> on-disk for fsverity. We can have it on-disk, we know that it's not
> corrupt, but we can not open it (due to first constant).
> 
> The first one is 64-bit/32-bit guard for page cache, what we can fit
> in there. This one don't need to be in xfs_format.h, it can be
> moved out from libxfs.

Oh, ok.  I thought it was the on-disk limit.  If it is just an in-memory
limit, the sashiko suggestion to move it out of xfs_format.h makes
perfect sense.

