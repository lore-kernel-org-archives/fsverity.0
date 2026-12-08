Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721439;
	b=PymTu0orP7t7J/d66Do6GW/jhbufLb7n2/DEOHa5D3qCZWqO0m719YIOHJLEvPj4GsuD
	 GK/Y8/c2SaBuOLG8ELOdKihE9ocicHuma924iEaB+CYyhjOrNaUap1KCyQA2g5IJYUbJR
	 WAngHxuOGf1ciIYRTJoz3MeHJonieD5rWDCRrli9Q91QyGcgZ5GGInvFV+7G6+n31VxAO
	 TTjNGVUOvaQcVei47lHgXt47hpfEAa0GTODRsaJKUcrAwuzX92qPxWhUg7yzQE9YbA8xT
	 FSc8CQuX8XXnYpMJy1YuIMaUH/0/0vBMXVJxvnPtTUH8XsZB14RjUV0oFpfNJgylpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721439;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=dWItG81qbn4J2nSOO9YOuAscbZgYQvdhbX+7z4BASdg=;
	b=aOGl+9bTTJSx0K7qtWZcqw81uUdYExGVBcdoW34Gm/voqyJAH/woeSaH3QncS8X99I2P
	 qp7hG2s86BkJpJ4X8p+JvZmFJG96HHgldvXnREDsuxUEfi2B+WHucTXk26DBpPzelmXG/
	 /HTvl7JKA+CxQG/lCs7lX80E6AlvMG8gecGTDSrOmQuCT+UWZkv/nmFvWNSoLa+82qwVn
	 TOeJff2m25QC3omZBJTe1/I9k7nUzvBGMPaSXmKcAPZbVPW4Hrb3omsp11q+QnX/l7A52
	 6ZxorrdlNnIAvI62KQ9lL5ItKqpdPtYukLaYDoD4Oz/Gg+9OQUPAmaiCY+z+r/n49HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBB0606A32D;
	Tue,  8 Dec 2026 09:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBB0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id EA55D68CFE; Tue,  8 Dec 2026 10:17:14 +0100 (CET)
Date: Tue, 8 Dec 2026 10:17:14 +0100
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
Subject: Re: [f2fs-dev] [PATCH v21 08/23] xfs: introduce fsverity on-disk
 changes
Message-ID: <20261208091714.GA1765@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-9-aalbersh@kernel.org> <sashiko-outbox-254906@kernel.org> <20261208072215.GC29145@lst.de> <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 10:08:49AM +0100, Andrey Albershteyn wrote:
> > Or using the helpers, although I find the semantics a bit confusing.
> > 
> 
> I don't think only local var is going to help here, we either still
> want to initialize it with inode flags or use inode_set_flags() with
> right mask.
> 
> So, I think this needs local var + inode_set_flags() + helper
> to strip S_VERITY.

Sounds good.
