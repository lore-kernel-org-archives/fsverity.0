Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914937;
	b=JFaVZyltubcyBpoPEzE/NGHuWYRRJvvSMEaEWTi62wSc6+TzrT7OHia/nM/HpfEkjvwk
	 uxn6AmitHs3EiSruQElnNrBn2lj2qogMs3dlQTO+4f4Uq73WU0uq1iEtb+CF7e+X2w5CP
	 1bciKl0ZpfzDOa3XS0Ugm4crYSI1jePLPFv0DdFHEoEcWsXKJmm13/TYWAsf04O5rLixo
	 KgsqB5MLgbnEWZh7AxKLxXGCzy25Kz7SloSBEcVH5F9bM2WVrMg/8aPoUYV7yCJK3SUk5
	 44ttXGSrhpwn4dWFOSSpDOPrKkRrq05DWJmwazLyx9zb2tUqX3d6BZyOteyx0gF8BKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914937;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=GlHFzCxwAOospayWoPVNgGQq6rMh8yVT5mT6nGTrmzBa81TyL7pOt9ECz4u4WabJzJjt
	 s2LTQuDygt4jH7oE2Uyc4jbSIxhwu63+qv/vU2TZowKnmP+6XPyFWWkM5tH/v3/bEdC4i
	 UvD4EtQAz8H76CIi6udfOp+WKBief0td/C+HD3t7xzrw5XpG82a4+VbUwno//YQxFm9lz
	 AQQgigcsBKLoRCdul406TUFH13201qsi4UdQeEiiX1c5S0KYlC69umPilgvw0H4H+hdUh
	 eh61NHlKc4lOFfDYtnyrov2mcYZen4qXcBpuxYvENswGS0mpQRIy9xDINMuqDXmG3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA220606A32E
	for <fsverity@lists.linux.dev>; Thu, 10 Dec 2026 15:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA220606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4BB0168D15; Thu, 10 Dec 2026 16:02:13 +0100 (CET)
Date: Thu, 10 Dec 2026 16:02:12 +0100
From: Christoph Hellwig <hch@lst.de>
To: Eric Biggers <ebiggers@kernel.org>
Cc: fsverity@lists.linux.dev, linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Christoph Hellwig <hch@lst.de>, stable@vger.kernel.org
Subject: Re: [PATCH] fsverity: Hold inode lock while building the Merkle
 tree
Message-ID: <20261210150211.GB7297@lst.de>
References: <20261209231745.53819-1-ebiggers@kernel.org>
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
In-Reply-To: <20261209231745.53819-1-ebiggers@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

