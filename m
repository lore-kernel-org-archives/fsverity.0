Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938159;
	b=TxzUbYAKXZgPN7Nzt5D3uaRMohb80GLqat3iU1U4AWsyXUwr19tU8riUlbZqCVGaNWFe
	 oU4hvjKf90kGBRn6BzyCtvg/jN43leM0paRsYJZFyDh1Kvpnufb1NHfk4FARa0UeYnrUQ
	 IGNJCQSsgKiyKitiXR9FFudxcJyu9DNux5as1TUSN7IV2kUo5o80XypkY1LJlLT/f4p76
	 ieNKUCLzwunZ64eFk1cTOX6eDiRWCdOv5MNtdlfaQdHS+RMhXy//kXYPbpTJCcUiZml1C
	 f0TpR0yEhZVqXzwrhLIKxRpUpk5L0W6ZUXdw9eJBwgcp8SCkhKTt1/GXv1lYYbBj4RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938159;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4zVd/mS6gu4RWmOIPQhbosy3a5CXLh/zek/ROnI2iVY=;
	b=etIsrG6PPoiWpr8E6tHHjTmt0ndrv+eU5HT8OTHx3bQGcWACiet85xtG/AUiVzUjwKEt
	 jgCZcP1LmTCVgBesifFt2XhTCRtAnizQgpW1C5VCGbhUedw1bSgehuDx6pRTNMrsOl7Es
	 9kCK3NDdEFy0uqu3jEuIf8/xYtNBrX+R+n2nJv5RIV/bc0L3xUXD9NCQQDenN2uAaFT3C
	 hJHPqJZ1pk7X3s8Lkko2F6+nY7TwBocN3dTfBpdGBFbNpz61tSRa+cFMB328ZFSif8vMP
	 aXwPyqB6fWjEZVsc1PQ5lR6x7oBd8yV1iq6jnyJZ8Hg0fJjH0vkv5FqkDJZNyn8APjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UnDYcXW6;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4F5606A31A
	for <fsverity@lists.linux.dev>; Tue, 22 Dec 2026 11:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UnDYcXW6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=4z
	Vd/mS6gu4RWmOIPQhbosy3a5CXLh/zek/ROnI2iVY=; b=UnDYcXW6s40+/4oZ/+
	wmbrS8XIhMABfKFkKu4bsn8DzoreqQmD3ttuB5l+bkfr5v+oqRep78OdDSuNPnNz
	rZfwpHTed3RsBHxWDpD1aXf1VOSh4M8C7VDCZ/u6nXlGl/eq5RaBi/7AwHbl1gAt
	KNKXJMezyKPt84vMvmRYyvXf4=
Received: from shaos.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDn4SnYWyprgObPNQ--.62625S2;
	Tue, 22 Dec 2026 19:15:36 +0800 (CST)
From: shaos <shawnq1@163.com>
To: fstests@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: [PATCH] generic/574: test mixed sparse-hole fs-verity reads
Date: Tue, 22 Dec 2026 11:15:36 +0000
Message-Id: <20261222111536.216666-1-shawnq1@163.com>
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
X-CM-TRANSID:PigvCgDn4SnYWyprgObPNQ--.62625S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1ftFy5Zw1rXrWrXr1UZFb_yoW5Zry5pa
	s29FyFkr18Gay7Zay3Ar48Xr15Gw4kuF4jqr97Z345AFyDXFZ7Gw1DKFyUWFWjgwn7Xrsa
	vr4vgF97Kw1jyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR15lUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RlygGsqW9lUfQAA3w

From: Shawn Shao <shawnq1@163.com>

generic/574 tests corruption in fs-verity files and sparse files, but it
does not cover a hole in a folio that also contains mapped data. Add
ext4 cases with 1 KiB filesystem blocks to exercise multi-block folios.

The tail-hole case covers ext4_mpage_readpages(). The interior-hole case
forces the block_read_full_folio() fallback. Each case corrupts the
Merkle leaf for a hole block and expects a read of that block to fail
with EIO.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: bash -n tests/generic/574 passed. Equivalent tail-hole and
interior-hole cases returned EIO on the patched x86_64 QEMU kernel. The
full xfstests harness was not run because the host has no loop device.

 tests/generic/574 |   47 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tests/generic/574 b/tests/generic/574
index ebe081e..8780d7d 100755
--- a/tests/generic/574
+++ b/tests/generic/574
@@ -24,6 +24,11 @@ _cleanup()
 . ./common/filter
 . ./common/verity
 
+# Exercise ext4's multi-block folio read paths on 4K-page systems.
+if [[ $FSTYP == ext4 ]] && (( $(_get_page_size) > 1024 )); then
+	MKFS_OPTIONS="$MKFS_OPTIONS -b 1024"
+fi
+
 _require_scratch_verity
 _disable_fsverity_signatures
 _require_fsverity_corruption
@@ -191,6 +196,43 @@ test_block_size()
 	corruption_test $block_size 200000 100 10 true true
 }
 
+mixed_sparse_hole_test()
+{
+	local block_size=$1
+	local file_len=$((block_size * 4))
+	local hole_block=1
+	local hash_size
+	local digest
+	local layout
+
+	for layout in tail interior; do
+		rm -rf "${SCRATCH_MNT:?}"/*
+		echo "Testing ext4 $layout hole verification" >> "$seqres.full"
+		truncate -s $file_len "$fsv_orig_file"
+		dd if=/dev/zero of="$fsv_orig_file" bs=$block_size count=1 \
+			seek=0 conv=notrunc status=none
+		if [[ $layout == interior ]]; then
+			dd if=/dev/zero of="$fsv_orig_file" bs=$block_size count=1 \
+				seek=2 conv=notrunc status=none
+		fi
+		cp "$fsv_orig_file" "$fsv_file"
+		_fsv_enable "$fsv_file" --block-size=$block_size
+		digest=$(_fsv_digest "$fsv_file" --block-size=$block_size)
+		hash_size=$((${#digest} / 2))
+
+		# Corrupt only the Merkle leaf entry for the hole at block 1.
+		printf X | _fsv_scratch_corrupt_merkle_tree "$fsv_file" \
+			$((hole_block * hash_size))
+		if dd if="$fsv_file" bs=$block_size skip=$hole_block count=1 \
+			status=none of=/dev/null 2>$tmp.err; then
+			echo "Unexpectedly read corrupted $layout hole"
+		elif ! grep -q 'Input/output error' "$tmp.err"; then
+			echo "Wrong error reading corrupted $layout hole:"
+			cat "$tmp.err"
+		fi
+	done
+}
+
 # Always test FSV_BLOCK_SIZE.  Also test some other block sizes if they happen
 # to be supported.
 _fsv_scratch_begin_subtest "Testing block_size=FSV_BLOCK_SIZE"
@@ -207,6 +249,11 @@ for block_size in 1024 4096 16384 65536; do
 	test_block_size $block_size
 done
 
+if [[ $FSTYP == ext4 ]] &&
+	(( $(_get_block_size "$SCRATCH_MNT") < $(_get_page_size) )); then
+	mixed_sparse_hole_test "$(_get_block_size "$SCRATCH_MNT")"
+fi
+
 # success, all done
 status=0
 exit

