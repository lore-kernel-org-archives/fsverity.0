Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373266;
	b=nS1w963+I2Ft3pfntJscXOcQzHKXfOPkf74a9U4FFwRnMiae/JOlADwchIm8sosDfiEb
	 jeCINvTgz812uY16DgLqX6lhpxT1cjjy8g/MUxHVA2pJVik10nGr0A2lEIyL/umXhyPWA
	 sPZ7HoxJ12/ipsPlxEpAhODeBxBIxdrqZmpAJCYi1UpPFH1R5DyTz7a8YHgiQg4LiiX57
	 ghKNrjmd8+NolZftSBYRFJ76XjfksYnBE6FAE+SFX1gKATDrHkX4HSm6Aa2wF4k+tnH8E
	 5QuK+yFBzv7AmE3zqNOp1GMGkkSc8jEbB5zYTJCYUGsyybzFaDVDKHUeLgaLkRfqBLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373266;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=uC96Ue9hSAU0NzrvNQZQJvP4YYpvHvUCspmrkcloUMg=;
	b=EqA1MKGvu6SCm3rAjW1bnvE7wgS1fXLIIOuPdjlra55eW91FvH1V1GR4hifekQzNLFYJ
	 jh5CaRK2NVnADkanuL4fkR/JQMkQj4JjMWBXKiSUjKKGkAVwh0y78lzWFG59OTb46nsjy
	 peeY9Mel/aZhrUDI7Ksbe31UV6w5A2PktI+4U6W9ZtrmdsQoJ/E0kAo7/CIZW4+MJDq1s
	 ZgUyeIu0dPI1IX0uSQ0jbZYEhCz83w8TLUKHS1VSfXkNVV4c/BE88g9wLbxTTWtY4N2YE
	 BcrLfl+XVZBjwX4TDDZTMPBpj2GhgcXkqzpWOPf6Tl8Zzk8oxc+FifZi5FRrOjpEBfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96539606A322;
	Fri,  4 Dec 2026 08:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96539606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4187268B05; Fri,  4 Dec 2026 09:34:22 +0100 (CET)
Date: Fri, 4 Dec 2026 09:34:22 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v20 14/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261204083422.GD18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-15-aalbersh@kernel.org> <sashiko-outbox-246315@kernel.org> <axFQy3cj0V7d-xS8@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axFQy3cj0V7d-xS8@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 03, 2026 at 12:25:49PM +0100, Andrey Albershteyn wrote:
> This is quite narrow but seems to be correct, I will move allocation
> before bio submission and pass it in io_private down to completion.

Sounds good.  Except for that the patch looks good to me.

