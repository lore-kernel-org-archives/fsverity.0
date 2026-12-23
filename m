Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009419;
	b=2R3Xg7lBXCbeTwXyQZSX4BXfX5usypAwv2TRqYFT7GNmqetm78j0rhT7Li4VDJIrLmLp
	 YGnKvGDrp2SKYCMdsB+CaPSOraApSwu8VmVvKJPLT8mX414im2N+GW9BWR69fRYsLr6nA
	 b66lTz5yy0XZHQRWd9Gifi2zohyKAijJJG/I5OR0mPdDsE5DZ3rvjIQgo6xe7nwcnkPKM
	 V6xh36MDa+AGwtBDF5YDzIz+yLhQklDpyQ20SNOljSXxTeaHpFJE/JqmOyb4LQMunaYYy
	 jt7Fdy6qlfBkv0J70zcaWMMjsqfQTU80xkKLaD2J15wda77qV3A4Lv5GOmfgyEm7yMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009419;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=c7cJT6VqyTH6HLyRVrl+4quSFGPR1LYwaBzYWYugUq4=;
	b=fmGaTmIfxipDHfYp19/EHZ3Tg1knfkr/DYBDDhu5FFiWiWY1d3+QVjYZsKDdoaSM/qqy
	 4uTqLaCBRdgZUom0uFBrbzo9ZZYrBreV4E/THw7SKDlJKXKNMyit0F0vsJByDbCdU3mYo
	 2F1VoB6kTZRDAuUFE/v6jnSykwrQSpPco+hMGX3TuA8My1lVlyHR6ndzE6x0FLLZ6B/ZI
	 ISHUjyonVvbt14B9zQZMuzpOqT/MZWpN8bAeeqofbhcp0KhlGiL8Cw6oTzMJzayRyqNMv
	 pFJjVd8r5vczMKs233HJHcuG12FS1nF0PeVqNTaDJRmxKb3ao1d7sxjVL8X3tnD1MCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZEW5CXSY;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E760606A69A
	for <fsverity@lists.linux.dev>; Wed, 23 Dec 2026 07:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E760606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZEW5CXSY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=c7
	cJT6VqyTH6HLyRVrl+4quSFGPR1LYwaBzYWYugUq4=; b=ZEW5CXSYkmsk8rFmX9
	NV3WK8+pOjxnh6o3gKoeB5xLJ9xXamJDxVvpWgDJLPKqjG6Q0RCcVU8iWcU4BfQ6
	7CqjxD5XQO+Z3zfwcbRjk+E1N5reCUwpGTCRRYpQXmZZ2LDdk23141XV4vi7JeSw
	MOh+PbIV8w9bSWAOBk7TdwV+Y=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAXzx01citr_0qxMg--.32516S2;
	Wed, 23 Dec 2026 15:03:18 +0800 (CST)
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
Subject: [PATCH v3 0/2] fs: verify holes in block-backed fs-verity reads
Date: Wed, 23 Dec 2026 07:03:17 +0000
Message-Id: <20261223070317.727984-1-shawnq1@163.com>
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
X-CM-TRANSID:PSgvCgAXzx01citr_0qxMg--.32516S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrWry8Kw1rurWxAr4DJFW8JFb_yoWxWFXE93
	9Ykw1j9F4rKF4xKF47Cr98XrW5Kayj9w1qkw43twnFyw4rCF1rZwsayr4YgFn7JanYqF95
	Gas0qa1vyr47XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ha0PUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hZPXWsrcjb4oQAA3r

Block-backed fs-verity reads must verify zero-filled holes against the
Merkle tree. The generic block_read_full_folio() hole path and ext4's
mapped-prefix fast path can complete holes without checking their hashes.

Patch 1 verifies each in-file hole buffer in the generic synchronous path.
Patch 2 verifies ext4's zeroed suffix, submits pending I/O before the
synchronous Merkle-tree read, and skips verification when the hole starts at
or beyond EOF.

Tested with a full x86_64 kernel build and five 1 KiB-block ext4 QEMU cases:
clean and valid sparse files succeeded; tampered tail and interior holes and
mapped data returned EIO.

