Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234393;
	b=NnfAlLux7Aom75PRztycowEBxbtTIgMp+9M2hLNng8UGs8TShd6ymMDx8+WkRgrRqIvU
	 yUA+xCIfCCc5/UwvcERl1QhFfUJFwtsZhebYL+yC19wIPDLTzzEpV7GtTrD1wNc87ilEZ
	 o40gz+rO9yb6NAJVhD86HANvDQB7bA2RO+3g1GFWnovZyKk1tUAVCxP90o3RC0CG6mOq9
	 NouYeWzovD5g4ufUuB/44Fk6b4nEVqnQSu5HT0NM3p3TyQ69QPiL+zuGkApgHjJ+j63OE
	 gXvhejBNUbrzLoCJjj+gROXgJ13v1SX+zFuR9N3EXPH2SLKJ3j9xEmehaycJis6r+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234393;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=RHig88vW2xaVh4RQTDbVI2DgRGph+rej3qkgdOWmm8hskAVRlQqbLI5YwRgsaTivqkPP
	 WUB7N9I61toBCseUH0YB1AOiWGblBKXe9Az/csmPdqeBYbMMa7yPKVrjvOoME1AN72UUX
	 FfOeZSxykdr9QorgZduEUjOTDu9vtIz6nSU9w4KfqYGOkjPv/xlreN2iFUSAs0mSKStjI
	 kGzTFT/yiCRAXK/URbtNdCPmn9Q6oTIrHQqG4denAkur96PErYsWGeWgKGP+Rwe2k15fg
	 6rI32yaPQlgnVvd2VjjWxUYGLVqX7A3vAs7pvqOCoLEIrW/891KIL1/MwbSfqSU/eDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B9A606A32F
	for <fsverity@lists.linux.dev>; Mon, 14 Dec 2026 07:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B9A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7399B68BEB; Mon, 14 Dec 2026 08:46:29 +0100 (CET)
Date: Mon, 14 Dec 2026 08:46:28 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 10/26] fsverity: hold shared invalidate_lock over
 metadata reading
Message-ID: <20261214074628.GC8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-11-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-11-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

