Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718409;
	b=AWFNvdUi7vNdYkPAYvc5YMZx58yqFv6rxdqZzPqiR89i3VrIdhosu9wq5kfCIlg6TD2J
	 djBCf7CmA+vsOHlI7Yasb3aUzTM+EOpdivUAcDWNuNg2TI0xb1okvbXJ5XTbX4lz/yuap
	 HIYxs6ShinVwN1oAqd38KIFhhqtmED8F2fQ9o22hYyQ6gFLkRTJ2wTYnEXDRkcYBoiZUJ
	 ZNaFYD3XwiFo1dqKbkJpwgs8JHSTENItGzBKD/IqevuRnIYDWF6DebTIl5h0Nfxf+ALr0
	 RgQxyjGeUEiK0rQtmaYOBxkEqS7t0N0o7fBwoPCOHIFqQ4RIMxK5RZ+stan4snCwM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A6oouvbPxWuPf9E9U8P9G7y07Hx1tTfvcNskTT5+1OE=;
	b=dm+Q8UHlQv1xM27pXFJf8tpWBsc4B7B67OVlpn6gYyC762kXBajDt2HapaX0U3mI/uyJ
	 4tA/yk6ft75tKI/weE93FuLjrYzdCDC/L46mfU6Z8j86mlMAj55mSZXU/xzzc33cHhcop
	 ZepatksdVbCAt2Xjf6gwiqW74Rz/oJZkipv9jd4Au2SIkPegl1jRxSgEQea5+VjjYquAk
	 Sn50bHAFfBxvXjwzNqB95yy/uwys9rN8m1XSnOwx7RM6i7MdRaurx8xCcWdx9NWWmlmXu
	 /XyJNXefWCf/dXbFUgJBjfJGMRm5L80KIxElGMl0ixUs5DopjYkdqDyJVLM62OUcqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StZr8P4I;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FB4606A31F
	for <fsverity@lists.linux.dev>; Thu, 31 Dec 2026 12:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StZr8P4I
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso1445120a91.1
        for <fsverity@lists.linux.dev>; Thu, 31 Dec 2026 04:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798718408; x=1799323208; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6oouvbPxWuPf9E9U8P9G7y07Hx1tTfvcNskTT5+1OE=;
        b=StZr8P4I6n4sx3ecpuCE0usP6Vpdd2CT5wMmR+upcc2X0Wqcspnq8trfAbAD7b0h2A
         /IE051uf8BsDrdEU6mv34GwPyHNb+rQhervwVULmykgjyczCZX8s2pZYPTrFdPQFjNho
         dQJptwzFM+IvUfbCJODEvsztYoHAaxZtZXfVWbdGmkomO/+/7daK/YBf+8hyJA5gcM16
         2VpCLa9Xgyj/GXg91jcpZCumZZ0x29bTrBRYqLKpj52J43nK7w30cg/vjCJ6Yxo0A2jE
         XofLMB6ZQTt0t5SkTZabWKx4xZVWe28R+zN2+SRki2Y6ti6CzUFKcHPiCwFg4h4tGx98
         0HOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798718408; x=1799323208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6oouvbPxWuPf9E9U8P9G7y07Hx1tTfvcNskTT5+1OE=;
        b=V3OzPt7QZewpAx6QNuxTtfuhk5qkmgjfT+5EGEQvYuxj8yPbBpriPSBQVeZbE6hUfZ
         Hp/owIwn4IFl3m70fYmadIaBrUsP/Dlx6Zx04MwrJdLtv95Xswp9XHvvSCQwmkzkrUfg
         zty8aavQaB1Uz/XLQwRT8mixxi23nynOVgVl/54fqsUfBdTpDSd4kdCbaEC+M5eAaHc/
         6xdEW3EJYhbSagRycJ5lzZ7fPANm5+0U4LB0AP8wIQTMUkMjVP3bxKmbIaDA1mKGbPtU
         WxEgtvDoPfY0qHl5mw6VsrByamTL8cOpkmPZ53BSKtBk8PG2osBNWLdJSYwb5xcK6EJW
         XoDQ==
X-Forwarded-Encrypted: i=1; AL+hErEDNCVQADskuhaCPFG3SeFbrRIDDKb4uASmoCkbCgeYpAjFXFqrPpduiu5kM0XUZTCNvTwlqJ4BhQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7y6+ewsmel2yfQsMY6BPkCBfRMC12ma3gFEZhRXeRQuKFGt5i
	7dA8OQAPD96EMwoSGJG45xhV9Ehz+VxTIMBRi3EJ9ZMxNXNwZejOTeYFDoYfscXE
X-Gm-Gg: AZFdTZcW5q1giQ7eG0AjS3bWptPycBKo10hwuisluE6NnWnpV7I0YzxrpADS/VdEafY
	fQOPygO+bAbyEbk2t7ciSkZ8ytrj4oganSOleIXvdi2PaZK5O5WQPxATh19f5CMBeF9+zLaWEc2
	tlsVk0pt7nMlPdW+C+iCG23PIDpfgtOpIP60F+54dXWMWxxn7TNDn5J/6tg59g3lud9pvwx9Vnz
	ObljshXP9427RcIsUfzwEToW2TqhoAGwvrjTHGtuu5lCuHUnJiNmGAyMJ1lli5OMjeyevI0ONnw
	VFA9YBYFs9C5TYE3DbhQ+n0sGq19Rf2ldYWkLbhLMM7G0CDNFHXuMkZ3iPeNThLzxqb07fhtGK8
	wgSpQGlH5k88LZy1KkAnTWCazVMhyspgzdRM5em6BNdvTI9jjXnppoXVrlQdcHHbMfZm0lc7sPV
	HR5P32A1kZzuL3rZdztpB9QBf25+eoPs7iK1U3mkrlOs6NbTdtMOJZmMur4KoVPIsUG6Oar/JFS
	qICQmYnYQJupT5BkzwUtWLfm5lXUdUbU0z8/tOyv1/iUcVtg5wjWzkqJgkz+WvwBUaNfdvve4Kx
	NmLRvpBYIZsfAAQ2X4t7DFEjIUa7KkGyKNiC2NMrjJOg8OkeNHQ5Y6i27Q==
X-Received: by 2002:a17:90a:c56:b0:3bb:bfe9:5884 with SMTP id 98e67ed59e1d1-3bbbfe95c2dmr16822659a91.7.1798718407939;
        Thu, 31 Dec 2026 04:00:07 -0800 (PST)
Received: from debian.mioffice.cn ([2408:8607:1b00:8:da43:aeff:fee6:4d2d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm33014590a91.2.2026.12.31.04.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:00:07 -0800 (PST)
From: Shuai Wang <wszxk123@gmail.com>
To: ebiggers@kernel.org
Cc: tytso@mit.edu,
	fsverity@lists.linux.dev,
	yangyongpeng.storage@gmail.com,
	Shuai Wang <wangshuai12@xiaomi.com>,
	Yongpeng Yang <yangyongpeng@xiaomi.com>
Subject: [PATCH] fsverity: export verification workqueue to sysfs
Date: Thu, 31 Dec 2026 19:59:41 +0800
Message-Id: <20261231115941.3371638-1-wszxk123@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Shuai Wang <wangshuai12@xiaomi.com>

fs-verity verification work is dispatched to a high-priority per-CPU
workqueue. In Android workloads which concurrently access many
fs-verity files, verification workers can consume significant CPU
capacity on all CPUs.

On low-end Android devices, this can cause two types of performance
problems:

1. High-priority verification workers can increase the runnable latency
   of kswapd and other latency-sensitive application tasks. Delayed
   kswapd can in turn increase direct reclaim in critical tasks,
   extending their runtime.

2. Slower storage on low-end devices can cause long I/O stalls in the
   verification path. These stalls can keep verification work active
   for extended periods; under sustained concurrent reads, the per-CPU
   active work count can then reach max_active, increasing CPU load and
   delaying critical tasks.

Both cases can cause application and system jank.

Set WQ_SYSFS on fsverity_read_queue to expose the standard max_active
attribute through sysfs. This allows system integrators to reduce the
CPU load from fs-verity verification when needed.

The default value remains num_online_cpus(), so existing behavior is
unchanged unless userspace writes max_active.

Signed-off-by: Shuai Wang <wangshuai12@xiaomi.com>
Signed-off-by: Yongpeng Yang <yangyongpeng@xiaomi.com>
---
 fs/verity/verify.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/verity/verify.c b/fs/verity/verify.c
index db8c350234bb..e6395f3dca26 100644
--- a/fs/verity/verify.c
+++ b/fs/verity/verify.c
@@ -496,8 +496,8 @@ void __init fsverity_init_workqueue(void)
 	 * latency on ARM64.
 	 */
 	fsverity_read_workqueue = alloc_workqueue("fsverity_read_queue",
-						  WQ_HIGHPRI | WQ_PERCPU,
-						  num_online_cpus());
+						  WQ_HIGHPRI | WQ_PERCPU |
+						  WQ_SYSFS, num_online_cpus());
 	if (!fsverity_read_workqueue)
 		panic("failed to allocate fsverity_read_queue");
 }

base-commit: 86d355d34e65da9a2d131bbebaa247b6b049823a
-- 
2.39.5

