Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906512;
	b=sSybf98eQl1rrcvJ88pozd7NnU2fmuEmZyZTHRIjLjT9Ix1VEo+TShvrLUnu/rFqkdJ7
	 j32p3lIbRtEKD+87jfzPPD6YeFYn3FZnFaA1apRxBHfiS/BsbIIdyPluLH1G+6v+QLXLk
	 oThqm7fLkyKEP6UtBSr7vwk9X6CKbyd5b7xNVXhEYpX9B0IslwU/wQnhaU0d34T9nTsaJ
	 /BVJw64U8wodVuMlR4xWk0bgFcgVHB3CiuCcnuJCmGvaTlcdNLRXh1nt3DKGm2A++bPVk
	 4PlQXcMpwkXh2HP6qN1zhBTfMM4ABLH/fHCy5Ue9Wm2CEs8J9mMS9PVnkvggaHFHVtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906512;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EQLYW2ZzpBUa6Y6Wr/zDPZw+uHuOQeeiBHaaFpOkOek=;
	b=s+b5M/BaZrrI//kPiUcZ64IFcELVI3QikXRLRV/wcRFeiMEHhWaCB385+XWbnLicxWYe
	 4ch79lO3ADsYF+wCugO7BY6pG0/pRaH8p2mMaAizsUI3i5T+Io/uLfGy2bYemSEGE1Aj9
	 gsMj26ZOXwHiMfBHEhfWbCwljHtYfCu/OAULGv15ob7RYmnmzeHVHI4aJSmuMVJDSjuKS
	 YVpktr/zuzs3IrTNw1FaEzLGFbAEjxYyNo9ENLi00sPdXdctFUpJY0zqHim0UzdazM7Cb
	 V8bT2juJgGKu0wr20KhvJ5juA06XgQqfjma+kytHmpwCR1kJ9zTnyBL5nMvx8z7Vh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TU4JLmFf;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C522606A688
	for <fsverity@lists.linux.dev>; Sat,  2 Jan 2027 16:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C522606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TU4JLmFf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=EQLYW2ZzpBUa6Y6Wr/zDPZw+uHuOQeeiBHaaFpOkOek=;
	b=TU4JLmFfQgBZJo00WT4oTWi5FKpt8gcI3MbeH1LKgq/Rf9t/zdy1mGjVd6wDAk
	s363mBcOOS8i4zqf+YKZoTBbVPyV0UjFOKKfAQYMlR+ifnQA5xJtEdvm8KnK9WKh
	AUy8C8mVuEAxVSTX5D2E5QBpWuWfi2CXnCjmZ0ytQOrAY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H3p2IjlrBcAtTA--.29911S2;
	Sun, 03 Jan 2027 00:14:47 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: ebiggers@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev,
	tytso@mit.edu,
	adilger.kernel@dilger.ca
Subject: [PATCH v5 0/2] fs: verify holes in block-backed fs-verity reads
Date: Sat,  2 Jan 2027 16:14:46 +0000
Message-Id: <20261231052805.d7c04929a7ec42ef@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230184921.GB2498@sol>
References: <20261225103854.2552691-1-shawnq1@163.com> <20261230184921.GB2498@sol> <20261230185426.GC2498@sol> <20261230190137.GD2498@sol>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H3p2IjlrBcAtTA--.29911S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcT5lUUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RfO3Gs5IndfhAAA3o

Patch 1 verifies in-file holes in block_read_full_folio(). Patch 2 verifies
the zeroed suffix in ext4_mpage_readpages() and submits pending I/O before
the synchronous Merkle-tree read.

The generic/574 test update is being sent separately to fstests.

Tested: the updated generic/574 test passed on ext4 in x86_64 QEMU. It checks
uncorrupted buffered, direct-I/O, and mmap reads plus corrupted-hole failures
from offset zero for leading-hole and mapped-prefix/tail-hole layouts.

