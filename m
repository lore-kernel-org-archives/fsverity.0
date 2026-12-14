Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234372;
	b=CfdF5tsbfiLQbzA/qO5Nl+6W3ZXxPB5JO+CUdEtcyBBM40CeRXazIeYgDWG7304C/DnQ
	 bnjkOsiPjS670R0OQTQhkN9MadHakm6hdRBsoBjwXPbH4c2QwLu49BsdlLYVnrahOAjh4
	 jYUi8l8Uc8Jo0bWRrCU5hVlm0k+8po7HzkVYZzJBbJnnRjvHseErR2eY0Yxx/ugI4RPvS
	 OQ6a9qvIMk8LtDlLEU5vzgbLlVYEgZDY6eWsc/O0J8TuH/LbKA4OQc0TORiCbqpEgDL6N
	 U5MsPqduJvm4UdzG69WHAZ3JIkqxzbrqXOagrwYG+1RLFGpDfFHu/s43M7oqA7aipwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234372;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=LQnuw+Fua3Q62ls0+WvT9F4dfpfL8hVgYlHpxO3IT59YxribWDtGT7rO/SAf4xuCcEuA
	 42kLUyT+mLofx6IY7nDoNqyseqZcmcLNp/Ur4JzD+Mjoch+IPMimJkKa9Lz6ww9PwPBTc
	 CGSu0aI/qeZ9gca8XVUx4rGLjq7DXtfiBnr7uIkPQkfeeMMgN6xdaW7Zxmn4/nxHnQoS1
	 OOstMIITQhBYHbSJ6Gd3idUW3F/RWFSe0eo2zxRkZ0I5xNgUIgn0tgSUCbTrQNOA8aAHo
	 /Ox7wiqDAVKLekdA/V98EkKIdvTgUlO9nzud7YPnQ9zcFqXq5gCM6uw5ls0Wxujrr9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BAF606A31D
	for <fsverity@lists.linux.dev>; Mon, 14 Dec 2026 07:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 06AE868BEB; Mon, 14 Dec 2026 08:46:08 +0100 (CET)
Date: Mon, 14 Dec 2026 08:46:07 +0100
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
Subject: Re: [PATCH v22 09/26] iomap: zero uninitialized region marked
 uptodate
Message-ID: <20261214074607.GB8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-10-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-10-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

