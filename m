Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234502;
	b=XW5RmfhHDQhorQkyL16Dki9aWJZ2oM3GIOs3ccdFQj0ZWxuUbARPTAg9ZfOzsd7do6WY
	 yCJ4aF64xGMVDSpmgNZfuOOXVbzDzWSRqobwhZ0gxet64Q+coDGE7YCGFPgXb3YGM/ovB
	 2vraWMnIFkSFUlMfQ+R5iEH7JW+MN+zqcFC6kC0e8SSV1/Yg/RQa8QlEe9p5eqSHSmAFe
	 yZoplekaT2rX5p61K4ga6yob4Z9KkecZVidR9iTiMd9++g6VPHK4eTbTdYh//gy2ivpNP
	 leivbfrC1tdRVGQq275toctKfxQGgZgB1kSShXfbmMtdpXuFAw+1kSKp2byXjEynqPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234502;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Xdud7xseYG55zN0Pw9Z8vwi2uClVrKlxx1vLxUZCEBw=;
	b=FxAIAh688Xu7NzTshqiMBee02UXAmIe7vB6b7hCMnEqwP1qYOEDK/k7YnvaBt6FDsRTO
	 lM+nQzEfXhiB8wNYl5h3Uxh/VJzYIVWxXUxzWYbVtrf8e0SjrLAPiypExsp4R/9DomvCO
	 kZeG1ydLbt0HPFq3Fg12ggxpbRwR/XgXk4rUDr6esMVPK2NT4uIwJ4hknJ3gJGQJYlw/G
	 8D0KnLlBAOfzGJ84TMph+1ieVyj8JgIihp6GUk1aIsMUjvcT0SlA7jwLIhhG7IxeT/XUE
	 b8d6hB+HRskamVSGzfMxuXy1P9zt7s/tN38uN0ediXpMMXEP6i7v8an/t++vngDz7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5131A606A327
	for <fsverity@lists.linux.dev>; Mon, 14 Dec 2026 07:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5131A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1BAD168BEB; Mon, 14 Dec 2026 08:48:18 +0100 (CET)
Date: Mon, 14 Dec 2026 08:48:17 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Message-ID: <20261214074817.GF8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-13-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-13-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good modulo the max size bit:

Reviewed-by: Christoph Hellwig <hch@lst.de>

