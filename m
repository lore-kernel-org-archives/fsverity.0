Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373383;
	b=rdh0Qw1onVGg9IaUABJvoh5NZ2Gfj3l1QPF9ooziqdo1rB6D4JFspgyOWWBPBXPPb/aN
	 3g7chq0WuhhkOWHMctpU7jXnrmDokbK1CabK2f5qG+JlgOw9W4ZE7aR4+66WUYAQcdDpm
	 6dBqyPVU8eRD9ToACFIKx/bU/eTI9lPtIrgiGrKwTBoX2zADXizUhuwrDB+jF1YS42XLG
	 yjSoGVQA0FgukW7mCt+tkVXcubFLVSUorS6n7XQcIcotboFr7MqIyNbqQEBBRmb2BAygC
	 L74A6BS54B0ZuFkW+boJvNnT+BgKPHqDmwVJ20yBewbdNG/Spia9M7rxIFyuKMB3Xcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373383;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=Qggj3PcN5LjqT635eBqyvGclFRkkDdorao4sa+9NV+jsm1dTok0W7k9iSaMv11jNT5Hi
	 LsbRhvmUhNVpnDOH5tfcTV8sILRYH5wxaSPQRXoRIuywsOJ7lLtJWe3vYEpVVYoPS059D
	 MnCPwG3K3gUzYP28QrDUBWS/WRDyCFowoZ6cM+zEH0ahR/jbczL2OT0RVieUz8RLgARww
	 Pfw+6kbExmSSBd1Wbnrmo5yD7EHTJTTY5jpk9TwWAn3Yy+QXkmpimlbWRokYkoCLQdJdW
	 7HYDSR1IuozyIfuQ8lqHTz6VK+ZDzRF4X7a2i2z2RW08LYgbCO3oREWwKrClj1fOwvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBDC60A3831
	for <fsverity@lists.linux.dev>; Fri,  4 Dec 2026 08:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBDC60A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 79F1168B05; Fri,  4 Dec 2026 09:36:17 +0100 (CET)
Date: Fri, 4 Dec 2026 09:36:17 +0100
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
Subject: Re: [PATCH v20 16/23] xfs: don't remove written extents past EOF
 on fsverity inodes
Message-ID: <20261204083617.GF18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-17-aalbersh@kernel.org>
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
In-Reply-To: <20261202165653.767961-17-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

