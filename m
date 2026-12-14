Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234428;
	b=2Co2WFHjNfrQNX9Q7/+YCpI8/bU9npo3ddEk0taaAlrUtvxIwqmkwVU3MjwAva0eQVnr
	 KHWbG7BvCNZ7nPB3+PoMP22pR7g7ClQF0dvspHYURvhKYwE3a/a2QwfP2P4P4GPOl5p4B
	 MQr4nFbCKiF0YcaF8AE7D5MlWcyNfx2q7ciKSAtLs7qyLx7VMIK4VYtYOPpj+UAMnG8Bu
	 FOZ/l7byLs3e4e8TGSKzsIjKFYMnWhOOISBwYIUNvlbyXy6hR8H3/rO7dVA2FUvYFbOs3
	 Nwj3N7i0HWi0kXjizNdk/sL22tedXOyWohae8ulT/OxJ7zlYiGNMkSimLJtNj/HHSdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234428;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=vB5iKqH4zYwFu7mcFaGi1PgIYV3IJ9+/a7qOTITXrSs=;
	b=KBbkwu+9YTKtrdUSBoRoDMPMVPH2MPdkYPjuYF1grLnASqd1H3i5zVDMhjGpx0wCTf3Q
	 Il29TOOa3EvU2W8GIAJgzUZs8/E9U+Y7z/bFoTSou36SYpzEvgpygiLLE2995NM6Zs9WS
	 Iu27GOm8Xvo7O/lmKsEsL0eXa83hhewtxUu15t/6bp6/p5EgNUU/o3/D03rJye76CHf25
	 CERaFF60yL4F3xvF4WsVt4pehp9NYCDJ9EFyS+6JAYeCch8Hsj2M4ilyJ4BVp3cA3Fkv1
	 TWjGkcDYn1LT7SlWOawVJNf7z/CK6RnhksYzytMa/tWvno8TP/7a8yI6jrhxciTfLKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68B3606A31D
	for <fsverity@lists.linux.dev>; Mon, 14 Dec 2026 07:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4F96F68BEB; Mon, 14 Dec 2026 08:47:04 +0100 (CET)
Date: Mon, 14 Dec 2026 08:47:03 +0100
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
Subject: Re: [PATCH v22 11/26] xfs: don't read-modify inode flags
Message-ID: <20261214074703.GD8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-12-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-12-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:32:17AM +0100, Andrey Albershteyn wrote:
> The read-modify without lock and inode_set_flags() is racy. Other
> threads can modify flags in between.

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

And this could use a a Fixes tag.

