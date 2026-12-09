Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784978;
	b=cvcC3+tL7ZpIilVgSlwHmG/Gmqt564Fbp8BuXfvm9dGPqzETCr5H/U4HEn4O/G73S8f9
	 tiEnMXvVNxIbgbgoGbSmCGeXBWvuK/R+Zh4J+ZesdT5wYjJjZQoDeZ313Ut3n7NW3p21B
	 ij1wY4kr4Z4+MTQMW8D1DokXi6L5ofeCye9Z/Zet3gilvzjbJcZl7kShvcl7PBI4jdXl9
	 pIKgCCMgohuOFjyg7ZuA80x13hMIkY82F6H9QxPEE7M3ThluEsA9xYksZBvOLK25F2Rr6
	 caVHRHwEi2nhPrP8Qh3VF5Sy3f1Iwtplnv3WSqAyXGW/u6zjmpoTF1XMDCuskWXKoZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784978;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Tw+NByOyjN7WVsrDbs/cdGMoVv4wdX4A2XerCK0z/iA=;
	b=F54ISxDLxNO3mkXpAN2oDff2wnFT6omj2tc3C1Ni2K5uFtOiaxG+vYroyn0gVVaJGjtk
	 ACJB5ze/uTK89vXnbAwgXvkZ2M5DPlL6gYlSilRkiTUazb8BLy7pTX2ohFS/bCXuDAUhG
	 AF22fU2of4GmYHJAtWRemgynGZvYBZhzNagm4R9SbpIKkz3RgGj/6/yXeI1QSSUFDhdLR
	 MBCDLn2Waysgn5fspuisaD8K6MrELZTPIKG+umEoPknXKt/q/4y9TVdj30GtQX2VCkT6a
	 +9FqN082rouZCbnX6HOp/pN5XqWfyTFEOy01T2dXuI0rJPzDQo78TJnK2i2Ro8Nr1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3218606A320
	for <fsverity@lists.linux.dev>; Wed,  9 Dec 2026 02:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3218606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jkgSc6mb9z1rrfx
	for <fsverity@lists.linux.dev>; Wed,  9 Dec 2026 10:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id C23AB40A4C
	for <fsverity@lists.linux.dev>; Wed,  9 Dec 2026 10:56:12 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5ZKwxhrJC9tAQ--.6716S3;
	Wed, 09 Dec 2026 10:56:12 +0800 (CST)
Message-ID: <8fac6cf7-28a2-4e2d-bdf7-5432ee1fdfc0@huaweicloud.com>
Date: Wed, 9 Dec 2026 10:56:10 +0800
X-Mailing-List: fsverity@lists.linux.dev
List-Id: <fsverity.lists.linux.dev>
List-Post: <mailto:fsverity@lists.linux.dev>
List-Help: <mailto:fsverity+help@lists.linux.dev>
List-Subscribe: <mailto:fsverity+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fsverity+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fsverity+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ext4: don't enable verity on inodes using the buffered
 iomap path
To: sariorkunemin@gmail.com
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Eric Biggers <ebiggers@kernel.org>, fsverity@lists.linux.dev,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgBnT5ZKwxhrJC9tAQ--.6716S3
X-Coremail-Antispam: 1UD129KBjvJXoW7KFyrAFyfJFy5JrWfGF1DGFg_yoW8CFWUpr
	Zxt3W8Gr9Yq34kuw40k3W7Zr1F9as7tr4UZFW5W3Z5Xa45Z345Ka1DKF15uF1jyrW8Ww4S
	vrW093WrZwnxArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7
	CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kK
	e7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_
	GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	UAwIDUUUUU=
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/9/2026 5:16 AM, Orkun Emin Sarı via B4 Relay wrote:
> From: Orkun Emin Sarı <sariorkunemin@gmail.com>
> 
> ext4_enable_buffered_iomap() skips inodes on file systems with the
> verity feature, but the feature can be set later with
> EXT4_IOC_SET_TUNE_SB_PARAM. Inodes already set up keep ext4_iomap_aops.
> FS_IOC_ENABLE_VERITY on such an inode then writes the Merkle tree with
> pagecache_write(), which calls ->write_begin. ext4_iomap_aops has none,
> so the kernel calls a NULL pointer.
> 
> Reject these inodes in ext4_begin_enable_verity().
> 
> Found with AI-assisted code review (Claude Code).
> 
> Fixes: bdcbb0f19e92 ("ext4: partially enable iomap for the buffered I/O path of regular files")
> Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>

Thank you for the fix. This makes sense to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
> Regression in v7.4-rc1 only. Needs the buffered_iomap mount option and
> CAP_SYS_ADMIN to set the verity feature at runtime. No reproducer was
> run; build-tested with LLVM=1 W=1 and FS_VERITY=y.
> ---
>  fs/ext4/verity.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ext4/verity.c b/fs/ext4/verity.c
> index 56fe3e5b33..645ff5a6a8 100644
> --- a/fs/ext4/verity.c
> +++ b/fs/ext4/verity.c
> @@ -83,6 +83,10 @@ static int ext4_begin_enable_verity(struct file *filp)
>  	if (IS_DAX(inode) || ext4_test_inode_flag(inode, EXT4_INODE_DAX))
>  		return -EINVAL;
>  
> +	/* pagecache_write() needs ->write_begin, which ext4_iomap_aops lacks */
> +	if (ext4_inode_buffered_iomap(inode))
> +		return -EOPNOTSUPP;
> +
>  	if (ext4_verity_in_progress(inode))
>  		return -EBUSY;
>  
> 
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261208-ext4-verity-iomap-14aaf03b43da
> 
> Best regards,
> --  
> Orkun Emin Sarı <sariorkunemin@gmail.com>
> 
> 
> 

