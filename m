Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764767;
	b=j6Wp+brSY8NRKZnYFr3KJYgtM52UawXZ7LBWwJrK2+aUu5mqF875IT+s1WioPXq20YO/
	 6dlgw88FlkT5QqJZhYrtcXOR9HxFpup3k69xrB+KsUMKPnqob4fb8sOOPW/xmwYzv315S
	 pxBIEj8HLJIp8Wf/mh1IVQhU9L2uBevD88DInsAPea0LnR7IYPioPRKP0OF5adATq8jWU
	 VWsLByvZupK8kk6nv0voJwcdzQyDgxukYeMqYfFEH4KlVA5ai6QgIrI/XPM8Jkn0wSrIQ
	 ge23XyCfU2KhgniGXDjq7YzFD4si4mnQjazb4/Wd2KMafleez/PR6A7tXvhhUYa+w3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gI9UouRisF32FRumSG/FwyAxePmtVaa786YZN9/LBs8=;
	b=3pX78rlyrjzRYmyU1JhcBIAr60gPMkT3LchJmgGmyP4+Emlq5Y+uyeQ20K+NZMFeZsAQ
	 mvnEbwtTKWQHwTC2l3YT1I9uSA4aIONhGODMtWiUwUqAte6jx4K+LCJXd9Ltx6zR/+RKE
	 PgB+PAJ3koZeaazEr0JkIiP6d93bsbCGgddKi2ba3gFb5StGLQj4IjVSWW7MwxFqPO8o9
	 qw4mDGSMb6OM4tcO3Dcw9XiC8vuQ2lEwH5T/CqwiW2EBoeWaTMZyHLCH9AoKWSNRTFpe0
	 fEUEIEuxjcORiyKvmllEwkevc+BRhXv32KNas3V/ZQspzVil3MW2ExIyvVeBGIx1Cww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZfBLLdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B51606A31F
	for <fsverity@lists.linux.dev>; Fri,  1 Jan 2027 00:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZfBLLdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672381F000CA;
	Fri,  1 Jan 2027 00:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764766;
	bh=gI9UouRisF32FRumSG/FwyAxePmtVaa786YZN9/LBs8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bZfBLLdQoCs2LF2AVhz0q8k/W/+WVCiiEjFTJ2DEAu2xQMX7Cipr+gVPC4me0jIbU
	 gUHxrqLzBJSsy7McIIs51woUGKkj0sdawtpzpuDrdtcFVBVgKQJJI9P86aQYDvI6fd
	 Hp+9KW8gt8LRCV9WyE6GJmGOifefai/pgcgeUzhoV3Sd0WrndQARoJ0CFQQ9o2P6oU
	 eUEyM9T8VuSY1T2if3n+AqZ7bAzOXLG0WpsvXgEiPI7R4/qnwZ7zKD4uiNvoRksRlp
	 hJ75xQocKdSLpAvH3jmZulbv/vhnRAeqQAL60XFxNPUCU/wgNVcbXzzNsz4jLG53jV
	 DBvUBAGng0Sqw==
Date: Thu, 31 Dec 2026 16:52:45 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shuai Wang <wszxk123@gmail.com>
Cc: tytso@mit.edu, fsverity@lists.linux.dev, yangyongpeng.storage@gmail.com,
	Shuai Wang <wangshuai12@xiaomi.com>,
	Yongpeng Yang <yangyongpeng@xiaomi.com>
Subject: Re: [PATCH] fsverity: export verification workqueue to sysfs
Message-ID: <20270101005245.GA164242@sol>
References: <20261231115941.3371638-1-wszxk123@gmail.com>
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
In-Reply-To: <20261231115941.3371638-1-wszxk123@gmail.com>

On Thu, Dec 31, 2026 at 07:59:41PM +0800, Shuai Wang wrote:
> From: Shuai Wang <wangshuai12@xiaomi.com>
> 
> fs-verity verification work is dispatched to a high-priority per-CPU
> workqueue. In Android workloads which concurrently access many
> fs-verity files, verification workers can consume significant CPU
> capacity on all CPUs.
> 
> On low-end Android devices, this can cause two types of performance
> problems:
> 
> 1. High-priority verification workers can increase the runnable latency
>    of kswapd and other latency-sensitive application tasks. Delayed
>    kswapd can in turn increase direct reclaim in critical tasks,
>    extending their runtime.
> 
> 2. Slower storage on low-end devices can cause long I/O stalls in the
>    verification path. These stalls can keep verification work active
>    for extended periods; under sustained concurrent reads, the per-CPU
>    active work count can then reach max_active, increasing CPU load and
>    delaying critical tasks.
> 
> Both cases can cause application and system jank.
> 
> Set WQ_SYSFS on fsverity_read_queue to expose the standard max_active
> attribute through sysfs. This allows system integrators to reduce the
> CPU load from fs-verity verification when needed.
> 
> The default value remains num_online_cpus(), so existing behavior is
> unchanged unless userspace writes max_active.
> 
> Signed-off-by: Shuai Wang <wangshuai12@xiaomi.com>
> Signed-off-by: Yongpeng Yang <yangyongpeng@xiaomi.com>

This would make the current workqueue a stable UAPI, preventing the
implementation from being improved in the future e.g. to use
per-filesystem workqueues or softirq context verification.

It would also only benefit userspace that actually uses the new tuning
knobs, which most users won't do.  (For that matter, anything with
"Android" as the motivation needs to, at minimum, come with an AOSP
change to actually use it.)

Please help optimize the implementation directly, as that avoids
expanding the UAPI and benefits all users.

Thanks,

- Eric
