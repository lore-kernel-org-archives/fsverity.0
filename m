Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259704;
	b=B2EMeqzf86uY8ewgr3+MXgjQT+/u+hRrlRKBjUnHrBnXKvAVDBeCMNAOjTWqrDICYIlj
	 X72cZUp+4duxw1a5s2ccHaDmC1gqe/r/UpBXC17Ke24von2okNcM787+D95KupJv4uVIH
	 PHCY2o49wF5KeygVbEmJ6O7LLj2z6o9ePnmUZhjXQwabbxGtALxvUVk5HWCs/dH18RkS3
	 63DnFQIgmGKpPgoeQSGr7z/vO72t+kdVuLky/GRzzMe8sA1B6N8raOiffv6+RBBE6oiCR
	 bT7tBVKBSD3UhDmQ3/jQBYDOW2VTZj2/33L5Cp0vgKSK+Vf7gCv4Cjs4iMxjGQDYw0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259704;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=9AZqhetEHHG3Z4devy0aaiE8is/jiq21oNRYD7OsRnw=;
	b=NIpTIpAKJJ1IFIyiwLcHkth/LA8RWm1ZErrJ6biA/h4MANVupmmzTjVsNY9nQlFjZTwE
	 m45/wmarsuIvK0CNcQHEYTdemi3FOG6nQAfKY9/kXpy9gtC3ntTkOGVG01eH7z1zXamzf
	 yWrr3e6VZBZJc2leSsgfFxEMAznP3JGJ11QpUmP5qPKZA87RJOlIriVjzH0Gq1GDdA0Fb
	 FOxCAVof6aLBPXSCqzmHQ+Kr99RvtRIZTHebAX5TZQmbPNWE6qNRlKFsEUMr8SEYUFgJ5
	 xzIJ6YZpAWRw1/f/J2BAG6W2eXTYUO3Xina5cDeNu8vXD0y+6cnapK3Tjf57WPx3e4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AF4606A690
	for <fsverity@lists.linux.dev>; Mon, 14 Dec 2026 14:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AF4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 68D7568C7B; Mon, 14 Dec 2026 15:48:20 +0100 (CET)
Date: Mon, 14 Dec 2026 15:48:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Eric Biggers <ebiggers@kernel.org>, Theodore Ts'o <tytso@mit.edu>
Cc: fsverity@lists.linux.dev, linux-ext4@vger.kernel.org
Subject: potential ext4 / fsverity deadlock?
Message-ID: <20261214144820.GA2142@lst.de>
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
User-Agent: Mutt/1.5.17 (2007-11-01)

Hi all,

ext4 keeps the bio for reading from fsverity files allocated over the
call to fsverity_verify_bio, which could recourse into ->read_folio
and allocate a bio from the same fs_bio_set pool as the data read,
and thus deadlock.  I think we'll need a separate bio pool for one
of them to avoid this.
