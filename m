Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696831;
	b=kuI66NnnR6Fv4hsmybAr9TJHb8yuHjA1icotwDY6KXG7wDT7w9gaH9xmzvnhGA8m5VeG
	 t/kbYC/UjH9vfx7mGC0sqqFe4R/Gw6En545Zv11eIHBA50tSDWtz4lnrdaRM6YyQ3C+2b
	 mRjnKGx2Z2QQTAXoDVFSD+A2yRKWMDamfY46mK/iXzR/I025XGuKoVK1b+GPbtArV89OH
	 dDXz6jVDL7ESVcH+AuMy6CYZfx4pQWOZtMLwbjgm8pufyq96MgfGrfoS1+SszR3k4jycR
	 pAxxV7nMHGdvOmSS+PGZ9r2aeQ2XjIQm7XfST419IXREMrSJpkX59YalIGI0xZzU65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696831;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=InSpsmsOUcyfQ0a5vRy8jnY+o20C4/Y4S2ta59ATlN0=;
	b=tt4kxOu9Bw1ss3q9Ol/JBs7l7kaGenMtfRpNGLxoMPUYDRn6W5+KB0EY+trgcxYk8fda
	 YmnAIc8dFuFdocewvz1AaeJvHm7U8CQLuUw9qRNcnNfKEszqIBZ3kLQGyn9r9b8hu3DS8
	 XXBqW56okkfEkIlXR01mam8ESocUzBrurt7gL59eGfI9nM4cYng6BmOtjXiABbdA4wkNT
	 ofW/PRLMa75pMCdqIkwBC5b6X3ZUnB3BCCCcQKB0kAQMXtfz0MobVwq75fTtjTRpFx36j
	 HAvtVsq90RMiUjtG5hlUOUm2ZnD5FAaX0KZ4O4VV1/PYlobxpo34T0LJaQfClQGVX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="l9Tc7/IM";
	arc=none smtp.remote-ip=95.215.58.237
Received: from out-237.mta1.migadu.com (out-237.mta1.migadu.com [95.215.58.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480D1606A31F
	for <fsverity@lists.linux.dev>; Thu, 31 Dec 2026 06:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l9Tc7/IM
X-Envelope-To: fsverity@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=dD79IJszIwplNlJBUfXjqeAXDf1hXBXYjSrpwjOJcf8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798696826; v=1; x=1799301626;
 b=l9Tc7/IMX9SsVy9X3/Bq8VehzbZ0DWdBVCadX/6NPeJ9Djtjg1MfGj9gk9ZPFXA7J9bn7oiD
 bY/75ZKC5CgwwY4GljKDmjHOBdp5HeAP5POlF277uo8ylOknaLuj80DD0r9rkMVwJA1nuQJ1v1l
 BiMiB+3HK6MupT4iLmNPpbzM=
X-Envelope-To: fsverity@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 01876cb289700161;
	Thu, 31 Dec 2026 06:00:25 +0000
X-Mizu-Trace-ID: 01876cb289700161
X-Migadu-Flow: FLOW_OUT
Message-ID: <af1dd6cd-8233-4f39-b1c8-79bdfc442eb9@linux.dev>
Date: Thu, 31 Dec 2026 14:00:15 +0800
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
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Eric Biggers <ebiggers@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>, fsverity@lists.linux.dev,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: don't enable verity on inodes using the buffered
 iomap path
To: sariorkunemin@gmail.com
References: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/12/9 05:16, Orkun Emin Sarı via B4 Relay wrote:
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

Nice catch. Feel free to add:

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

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

