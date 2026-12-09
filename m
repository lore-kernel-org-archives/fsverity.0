Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801946;
	b=QJuLlnS9Mn160piAZAqpjwinn0tveE3OCXTO5w3EYpE8B4Ao2dxDoG03NwFoFQGgSBjL
	 8KbUsFwUwnc93W8KG9PluI4f85Kb70pc6Vb5kUX4/MOFkF/S4FzD3/7sZzg/aZjRAedxK
	 El6qJEyzCyPdeoAiIfnJPKza/iAgWpq4E7Rxkbpz/BJhg7UNHJzTQOGuhQYE0SUvW1F+G
	 n/ZaTrP8zONEugQEUPkPED1izLEFvjjyg8uJxdLlw5J9d4bnW4RH6MXBryhP/zM5KOfv4
	 Q39M8xMtQsRHMtwqX/pZS4rtSLj3COfyOJNOY/VrNflmRW9tcMAcJ+0FuwtYobzNdHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801946;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=wFxo5E23x8Q6sb0spBiiimEOVohthlykxrgpcDaWmts=;
	b=w4tgq13BDNrch2VlEWBAoqxCY1YOqhshyjDsewSG3yac2lhdUlswyHwodmjsl0XJLbPY
	 qyn8Px5wCpCZSqyZygn6KLiFFT72joz+YGCHLNPRPDP2pXap4aSM8Z2aUNRqlKIJ1JX4t
	 8uBo1/TiR/xxEfCvXoic51yMhVuNya+TrMCFtdXeroPIStXOQKTRNFce0iuH8ja3vxWxZ
	 fQ0zjxLARoOdoedghTHIpyP5dKts2hOl8fcRRobp4LWrDUCZELTxbIwSBMsaUO6wmKVzo
	 wdCHtrIa9mRYzr8r3dG8Kk6CEPMD782l3WHhPwcpp1orA3z0+C7geZR6ogBElIwl6Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612E2606A330;
	Wed,  9 Dec 2026 07:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612E2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B67F268D0A; Wed,  9 Dec 2026 08:39:01 +0100 (CET)
Date: Wed, 9 Dec 2026 08:39:01 +0100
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
Message-ID: <20261209073901.GA25300@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org> <20261208073749.GC29399@lst.de> <axg1ERXcRP5G8u_r@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axg1ERXcRP5G8u_r@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 05:58:26PM +0100, Andrey Albershteyn wrote:
> > > Flushing fsverity_read_workqueue (or draining in-flight fs-verity ioends)
> > > during unmount or exit_xfs_fs() would prevent executing unmapped module
> > > text.
> > 
> > Yes, we need that.
> > 
> 
> I suppose this an issue for bio_complete_wq too, right?
> 
> BIOs in-flight
> -> unmount xfs.ko
> -> BIO completes
> 	-> xfs_ioend jumps to iomap to iomap_finish_ioends()
> 		-> unlock folios
> 		-> xfs.ko gone
> -> return back to xfs_end_fsverity_io_read()

Actually I think we don't need either.  All fsverity reads are
issued by the page cache, and inode teardown waits for the completions.

