Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195168;
	b=lmXiB8X+34bR7Aq+/MnJ1dnXA2B8g0fyuGGlfyqvWw/uUm5WdxOEUBYMjVnJ0Ibml+MG
	 NW1sMG3qDp7HKRE5wMvdZAIZfQApIXZYUq9QJJfAjMUdH32gnQ22rcy5L/jaaXCkNlnfk
	 +vtBLTD/rVS+7YX+mhpVLdNHfNuhbcryvgm4YUTWmBtsRhBtejlyUV6wn0iybZOf/DyJc
	 KzFSjCTq5xUvAkAuyYya+K/jgoufKmYTitJtC6d2vHTZKpGPWTSHaHZvBiKEtdaUKMIXw
	 pKFOGtzzEu7DR6VH6S8CMG0bjAYk9RxkpvRCoLV8ud/cZGqyUtYsUS3hQ58AnyvH7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195168;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5cgMxYaFhRfwhANl8l1natBWxPIUgWPh85Fg05r5fu4=;
	b=EKIJ+OjUf5Q7m2gGQpN+Q3DN1rR2+fH4PigbWfsX47FA/CaFEPAkL+HL8r9O3oRwwxnK
	 6ewM5f58zZt9rvhmoy0viYplulFWoQJ+HGHhxAxXaWdA8BEZws34z5fgPquePLZ0Vr8/p
	 ANdjSKGIlV365IAhq+i7h9x96tWbiSjAjBEeV/dCMpfQuPiOy40gg6srZz2uFvjzckDwa
	 by1RhblrWnabdOTpouhYLKZtVOvqN2yQj4oTGU66HeCMNCmSMqZimInal3KE/btzs5D/V
	 qSVvezmnHaIoMsIsXnczJ4gBdYvTIt7PjjZmFAR4UF9AXO/YudoEa9eFMY8Jr8jYlfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jfx0DGmM;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4F4606A31A
	for <fsverity@lists.linux.dev>; Fri, 25 Dec 2026 10:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jfx0DGmM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5c
	gMxYaFhRfwhANl8l1natBWxPIUgWPh85Fg05r5fu4=; b=Jfx0DGmMR3snSPgRhy
	B5tNkJ/00NJBVTD6PdrYsXJzs/H3ErbCO2wGwDUGar3UkTVtaia9X2iTsTMBEa7d
	HXCZ8cJ5T/m6B1R4CTPGZ1NY7ELKUNuMtesTzhisxkSe34iysUYHyOvo1SKzAjqT
	kxy4ZVJzpxfB8XKnvG+UX1g3s=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnD0y+Ry5rz4N2SQ--.49301S2;
	Fri, 25 Dec 2026 18:38:55 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Cc: ebiggers@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org
Subject: [PATCH v4 0/2] fs: verify holes in block-backed fs-verity reads
Date: Fri, 25 Dec 2026 10:38:54 +0000
Message-Id: <20261225103854.2552691-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: fsverity@lists.linux.dev
List-Id: <fsverity.lists.linux.dev>
List-Post: <mailto:fsverity@lists.linux.dev>
List-Help: <mailto:fsverity+help@lists.linux.dev>
List-Subscribe: <mailto:fsverity+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fsverity+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fsverity+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnD0y+Ry5rz4N2SQ--.49301S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrWry8Kw1rurWxWry3XFy8uFg_yoWxArb_u3
	93A3ZFvF4fJFsrGFsrAws0qrWrtayjg3Wv9390qr13C3y2yr4rZ3Z0yF1jvw18Jw4F9a93
	G3Z0va1vyw1avjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8AgA7UUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R9ndWsuR79RaAAA34

Block-backed fs-verity reads must verify zero-filled holes against the
Merkle tree. The generic block_read_full_folio() hole path and ext4's
mapped-prefix path can otherwise return in-file holes without verification.

Patch 1 is unchanged from v3 and carries Eric Biggers' Reviewed-by. Patch 2
clarifies the partial-folio cases and the EOF rule in its commit message.

Tested: x86_64 defconfig-derived full bzImage build with CONFIG_FS_VERITY=y.
xfstests generic/574 passed all 1 tests on ext4 in QEMU. The earlier v3 QEMU
run also covered clean and valid sparse controls plus tampered tail and
interior holes with the same code diff.

