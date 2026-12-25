Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195164;
	b=Wr6p6TaETy0sUe6Ldx3J48nwBYHiuNw0Hgm2ycQG1QDzaCjQmOLkAHhVKIBc9vfqHXKz
	 21hdNrZ0C1DrF4rTxgwkx2otqjFJQ+XvtwjquJ5i8c49STTgb+wR5wBaCMcKgKqFGqL5q
	 +BUizu2v330sRZGesq2dSlsGCgzsfYRQ7lsbIbTTZIHdchwqYG3LJMfxzzbgRbD+LxkXD
	 iHfqBm9JytiizR91ZNaA7F+w8jiZJAV316FnQj0MHMKLEjrFE+mCYQmorFSB4XzZ/MpXs
	 6oNhqWybW6Ia1i54FRtkYFJ7J6eE6IWO51+6vSAaQYNnPKPuq39xxLQ16q4HHFN2isA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195164;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DNSbpqlhat8scPfo2wLGV4/57yIcpIghWxnrrswOnmM=;
	b=zcw5CMwYM6nVHxtoBMaEpScY1IJ3vCUlshXoWjQ5xXB6hT7VRpfzJ5A5Ch/0uBtlvaS0
	 Ue+J5uFb7aBc5UDlwzCmW6QLssxteWwS8NXtaEZggEZawpawCtMu59o8At7JwHrimYsEx
	 eUW5d1a9WjA3MK7hWV2sUyWDfher8z98qjjyAeQnVXhE4QQ4SH4uc60w3KM/yZlvWKCOV
	 RVoWTjr94b2vtvG4JTYjEiEFLAiC6Qt5v5LYTdt79T2tghBuKL+APSSL5n26WvVyKSLEL
	 fA3GDIUDJCf1OLUA5pvF6fUvLsy+Jxpv5luUBirctLSorLpLaf1+7gOKemgjmP5L46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ntVu0F9s;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A111606A320
	for <fsverity@lists.linux.dev>; Fri, 25 Dec 2026 10:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A111606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ntVu0F9s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=DN
	Sbpqlhat8scPfo2wLGV4/57yIcpIghWxnrrswOnmM=; b=ntVu0F9sdIFics1j5/
	rrerHTQf7S8i2tBloXOYDyK5148NbRVeWA3UrL61ZDWfAew70zTyjdGeY0dW0sfu
	+RMrm3POJooc7HJ0eV4BQ5Yrk9vxE6Lh0NwuPVyOvqCdTyqxXQ7btn32i1eq+xAx
	A96m8fUXnNdsFhkbU4kBShqfw=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3IJPJRy5rmYymNw--.58730S2;
	Fri, 25 Dec 2026 18:39:05 +0800 (CST)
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
	brauner@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] ext4: verify hole ranges in mpage reads
Date: Fri, 25 Dec 2026 10:39:04 +0000
Message-Id: <20261225103904.2552732-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgA3IJPJRy5rmYymNw--.58730S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr1rXr45Jry5urW8KrW5GFg_yoW8uryxp3
	9agas5GrWrWw1xCws7G3Wqvr1rCa4DCF4UGFyDZF13ZFy7Wa1fW3Z2gF1jvF4YqrZ3JayI
	qFsxtFyxXF4DJ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrpnQUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gpqeGsuR8piOwAA37

ext4_mpage_readpages() may receive a folio with mapped blocks followed by
holes. This can occur when the filesystem block size is smaller than
PAGE_SIZE (since v6.3), or when large folios are used (since v6.19). For a
partially mapped folio, ext4 submits a bio for the mapped prefix and zeroes
the suffix. The suffix can include file data before EOF, but this path did
not verify it against the fs-verity Merkle tree.

Zero the suffix and verify it when it starts before EOF. Submit a pending
bio before the synchronous Merkle-tree read so unrelated I/O is not held
while verification blocks.

Fixes: db85d14dc5c5 ("ext4: allow verity with fs block size < PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v4:
- Explain both partial-folio cases and clarify when the zeroed suffix is
  verified. Wrap the commit-message and code-comment lines to kernel style.

Tested: xfstests generic/574 passed all 1 tests on ext4 in x86_64 QEMU
with CONFIG_FS_VERITY=y.
diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
index c7b6cdb2e1243..afc30ba42f785 100644
--- a/fs/ext4/readpage.c
+++ b/fs/ext4/readpage.c
@@ -252,11 +252,25 @@ static int ext4_mpage_readpages(struct inode *inode, struct fsverity_info *vi,
 			}
 		}
 		if (first_hole != blocks_per_folio) {
-			folio_zero_segment(folio, first_hole << blkbits,
-					  folio_size(folio));
-			if (first_hole == 0) {
-				if (vi && !fsverity_verify_folio(vi, folio))
+			size_t hole_offset = (size_t)first_hole << blkbits;
+			size_t hole_len = folio_size(folio) - hole_offset;
+
+			folio_zero_range(folio, hole_offset, hole_len);
+			/*
+			 * Verify the zeroed suffix because the bio below only covers
+			 * mapped blocks.  Submit pending I/O before blocking on the
+			 * Merkle tree.
+			 */
+			if (vi && pos + (loff_t)hole_offset < i_size_read(inode)) {
+				if (bio) {
+					blk_crypto_submit_bio(bio);
+					bio = NULL;
+				}
+				if (!fsverity_verify_blocks(vi, folio, hole_len,
+							    hole_offset))
 					goto set_error_page;
+			}
+			if (first_hole == 0) {
 				folio_end_read(folio, true);
 				continue;
 			}

