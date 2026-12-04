Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373100;
	b=l1j6Gz7mPlK6Bbp5ev1flpQpH6cjuxsVAK7NXpV3ozx1GauR0SAUQBEn206sXAnUMB/J
	 ORPDR5tb5wPyw+f7ZNbZXnxcPDTpoHTYMQgAIZDShjT2LDBoTmxLiTRSJkqU/nY8Ii3gx
	 3wLW1AOU+4WMhr/ZqIVrPAlXzXQxp5ejkFETrDKyPqLbWwmdyZlqZ6a6ouPw2Rwz9cQbF
	 syI9w9NrX4OMOT0g/uk618H3z1GyR7M0/Or7nEl4nLKo6/4TZ4BU9+Tcls0HEtmypFhIa
	 O6SYqxmTECwtw0zIphisfNuZP1t23H0xeD5hiIDy+gBirkoghNKk7lgxlMhv2cAhO6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373100;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=OiXHrvsxrujIKsHlf1GAZsRIi5n6IG6Km7O47+8ndTn2D7jq7snn1FC1I8FXrJAk6J13
	 fDon3boq/ifThYfC66/tNWCuD35TTce1lB0vbOwaDL7DPJMULnFEsJSrcwXXK326IoHpQ
	 PZXc3ArBEH3wfjuu5iNBZInxO0haziZo2soEpJdAoHlhp7g86sSxZQw9yqaLs/YGFs5Tq
	 t0BBujY+PNpaFK5mBXldkCNf/F1/IY+Gsej1fnYMnd7QwQrTCU1WIreTwhT6uOTiY+1Dr
	 QFxouvni/Uz0NVNaoHKUelzWaNOscaGB1XPeXuVMU9FbEJPfu2vKeLn7p8ReOcW3zYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC71606A33B
	for <fsverity@lists.linux.dev>; Fri,  4 Dec 2026 08:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC71606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DF06168B05; Fri,  4 Dec 2026 09:31:35 +0100 (CET)
Date: Fri, 4 Dec 2026 09:31:35 +0100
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
Subject: Re: [PATCH v20 05/23] iomap: use fsverity_is_building() to check
 for fsverity IO
Message-ID: <20261204083135.GA18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-6-aalbersh@kernel.org>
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
In-Reply-To: <20261202165653.767961-6-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

