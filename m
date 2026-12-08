Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715488;
	b=PKZvq7CihdOUQwGyJQCl7HaBo+EcZEV6m5kOw82DOa5FvTPbAKOe+WpBfjbOM9Wm9jty
	 jsBLiKSG5hxztr3yjYBlMrG+3GiRI8y5gKqE1nCBtADVaKELTGyIidXgJm7AtjGqVnBig
	 CYpbOKK2o3QQ2ngLNDffuGNXGef1FDhc9R1qTBMpsAZSnk/Bzh60Tu7jR4bNsZ6NOl/wK
	 8XLXCc7nWUiVECPaCJD7JppOe42BodUB25BIkFPMdxXjzHCR3STsaPkjcEKCpfv7i05rm
	 6uEyRCGAvBmJuG96ApAmh3sKf0hayldRKtIqD2Zt5ul/TPbsv0zbWs5Po1tNlV0cMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715488;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=XV4wurCj9IZw+y+1KmBsfH84AXLxJi1y77O6ZytY4d6PvGOJuEyv66IwboU6LYb6o8V/
	 aicgChFB9/fWmWZdqmGvT5ZrCSDCC2nqpt0CxmnS49A4TW9MG+wqValdiQBigLELCilrO
	 IaHE1Msu/Go6dUKD2k0mG6cRpK9iH2AdWg/2GAiENYvTaQy/abykCxHOjiiw03akkImOU
	 ucoVQnEIDvkP9r232V9LcptBZD1E+Ss15GUHgc10KvtOCIMtT0g4I+HJSJHfZMiSrP/KQ
	 ZfsByxA1fpoYI7Uh5DyYiP+gEqtyLWdSca7KLoVwZ1VTq2C7vG7mAD1mrUXwoO1EB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF717606A31D
	for <fsverity@lists.linux.dev>; Tue,  8 Dec 2026 07:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF717606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D5F7468CFE; Tue,  8 Dec 2026 08:38:04 +0100 (CET)
Date: Tue, 8 Dec 2026 08:38:04 +0100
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
Subject: Re: [PATCH v21 14/23] xfs: add XFS_BMAPI_UNWRITTEN to unmap
 unwritten extents in __xfs_bunmapi()
Message-ID: <20261208073804.GD29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-15-aalbersh@kernel.org>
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
In-Reply-To: <20261207171031.147822-15-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

