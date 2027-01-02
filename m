Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906511;
	b=Yp/nVwMVru0giLO3l4CiY0bIZeI52qsWOZD2J35Lma5OMjZo8lkWi6k37RcMctDypwIy
	 4aoOu+u8+fXZije4WqKFyth3d28BXXrBKKt7qdtBaap26zb1AaKU/fwoGQ08YI5bK7JVn
	 JNSJaGLG9hU0aZGCtqSXDgqUNj/jph1bPqxfyaF7Fcsu+dpa2nUW3fMVsvZTeB9CjEzOH
	 T+r/q63hmwSmwk34LgH4vyourQ5CN8YFTPpmxu8eNYyT04Y1Lwi1YFPGavTIvJ89Znniw
	 GStlK/NAIhRBy8zlCnJ0oqp5gck4gFnoA2KiRI1akxTRrGkGLpbOB6A+sg64aNfdnJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906511;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=25lJQWsUMRu1bKE2q9XZFFA0w4KSkk5cFH7BhMVSvYg=;
	b=4Z/7mU3NrrDznnoi2hob9I/h0vLrToOV/5RY2jBw0THvXeutb3kDumcbFwtIFfYC9zRY
	 Eo0DFpYabbXd41F+2xeOyG/et49NUXLL7sflz7EcNcnfb4Jf1QVBIOaR0iyT17LUnjbWc
	 3ZSK1c++NWUWnMHMtV8UvcF9LAADI4pc8Msj5tJjpcD84YoKgyBuWt3257aYZsttZmhwA
	 bKzMpKl6/5yzfY39jGgQDqaqv3sFYcbe8oAj1KRhSAJ7O4XaM1/fi000J+xkL8sF9riWX
	 nqr6zWQh4fjA9oUwgEo+8R3yZngFRlcepzAVPtO2945nMRUd/Gvj5sHHvQDeGhA5lnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="BFVo9W/N";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFD6606A685
	for <fsverity@lists.linux.dev>; Sat,  2 Jan 2027 16:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFD6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BFVo9W/N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=25lJQWsUMRu1bKE2q9XZFFA0w4KSkk5cFH7BhMVSvYg=;
	b=BFVo9W/Nxu7OXYEms+xxV+3r/QbHKRwxWIL7ICCu94iYrR8IbkluUlo9jnImH+
	syhEb7BlzyXz8DJopsHALqo1hB1dGHTp3NMkZPGWG//W7A5i2wSGjQfgjOg07xa3
	fC/ktxHWFavVimaEEt/golW/sfHBDwg8bVvglJiLJHwPE=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3MAiAIjlrlrYGOg--.4966S2;
	Sun, 03 Jan 2027 00:14:57 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: ebiggers@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	stable@vger.kernel.org
Subject: [PATCH v5 2/2] ext4: verify hole ranges in mpage reads
Date: Sat,  2 Jan 2027 16:14:56 +0000
Message-Id: <20261231052805.1f317030f74e4a38@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231052805.d7c04929a7ec42ef@163.com>
References: <20261231052805.d7c04929a7ec42ef@163.com>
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
X-CM-TRANSID:PSgvCgD3MAiAIjlrlrYGOg--.4966S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW3Wr4ftFW5Cr4xJF47Jwb_yoW8Zw15p3
	9ag3Z5GrWrWw1xCan3W3Wqvr1rCa4rCF4UJFy7Zw43ZFy7WF4xGa4DKF1j9F4YqrZ3Wa4I
	qFsxtFyxWF4DJ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOhL8UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QHR32s5IoFf6gAA36

ext4_mpage_readpages() can receive a folio with mapped blocks followed by
holes. This occurs when filesystem blocks are smaller than PAGE_SIZE or
when large folios are used. The bio covers the mapped prefix, while the
zeroed suffix can contain in-file data that was not checked against the
fs-verity Merkle tree.

Zero the suffix and verify it when it starts before EOF. Submit any pending
bio before the synchronous Merkle-tree read so unrelated I/O is not held
while verification blocks.

Fixes: db85d14dc5c5 ("ext4: allow verity with fs block size < PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v5:
- Re-thread the patch under the cover letter; the code is unchanged from v4.

Tested: xfstests generic/574 passed on ext4 in x86_64 QEMU with the fs-verity
hole-verification patches applied.

 fs/ext4/readpage.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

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

