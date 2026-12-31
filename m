Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718971;
	b=IuVBVeYTmVQcwVGSoGw/EIof+yOyyJq5oHixjeymJ5Gzq34qO87+Hi4q7BmXvsaIf1jv
	 ALOI5RWaootoLNb3eIFkxPHDxQyw/xTBrNzwwZ5CV2/afSWquddEJbElnXI6hgehdUwbF
	 fHpvZa+d/o0tJg8GBl8Eujt0Vju3Vh7p4goT8syU/R2/pbmzOhyKp4lz/viCZy6/ovEMm
	 V68i+7TXtDO1WIxf76YnExg8UMo995zXYAbnFZzjHio4nHtPrytF5j5MeQpOyjeVvMHwe
	 D7CWpGQeevCSTVvRiTI2YoEo3SFUE6Qa1nujaT0YkuBe9qKvpiujGVclXHCM4HvRKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wD2dVhlUYjxZngaCU7wPv8cSkJn8o+0wQ694HeOPqEs=;
	b=IBV/ePH3jqkJxCrT2CORJq5susGCfFx9x2cH4iWpXfiiR7jtvklpBy5FFa9frHBBvJcO
	 5zX4jIr2+7NR9QHdccZ4fgIwFJ4oPfY+P6QL0Ez2Uw9mT7fxZ0o/KuBKYbfTPPwpwj4ON
	 FDwlfm6wUM1itkL0pe09DpT9s9HjYkRnpkjKJRTsSNmxo2SLd5rCAVMp9J1z52WzeE43t
	 fJKF7HD8Vs8AxgoAId7Ux15TpxO7PFA5XvJ7uSQeuXrAXEF3vXTWWKvOOSvUMrHoas8z/
	 7Jx9i27TvedHXbwYIy83Z7uUSKou3bVOv2sS9z2A6VGNCqXBvqr1Kjl38mpl3IecO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGyAXwux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3B4606A31F
	for <fsverity@lists.linux.dev>; Thu, 31 Dec 2026 12:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGyAXwux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1521F000DB;
	Thu, 31 Dec 2026 12:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718970;
	bh=wD2dVhlUYjxZngaCU7wPv8cSkJn8o+0wQ694HeOPqEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NGyAXwuxhuRctJddSVkphWol5RfSDLqf8hCCX1AzHWXvNC00kaaTrh3Ml7xCzl9QO
	 Olpzs9qm80oEMiTDVAdvZJS2sgA2HO4gusWZWjpYynIcu6D/jfJKF1yyjsXB8UHTno
	 GDZrr6JGlPVlzerTrwhutAQ++YIYURCLkWQ9HqyZUSgxliuqRvBSGypIZ1UcPZWVNu
	 9jAbwElZ6yXXHLgZyDIJOx7yiPqyPdDH9FCvksjuJNJMyhyJhyebP3srNsylbo3rlG
	 el6syr0eSARz7i07JuY1mMSSDf9tQS/j4C4OwtgNBW9riGLueHFXE3cReiyHS8g/m4
	 EddYOetMoffKg==
Message-ID: <sashiko-outbox-293911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fsverity: export verification workqueue to sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuai Wang" <wszxk123@gmail.com>, ebiggers@kernel.org
Cc: tytso@mit.edu, fsverity@lists.linux.dev, yangyongpeng.storage@gmail.com, "Shuai
 Wang" <wangshuai12@xiaomi.com>, "Yongpeng Yang" <yangyongpeng@xiaomi.com>
In-Reply-To: <20261231115941.3371638-1-wszxk123@gmail.com>
References: <20261231115941.3371638-1-wszxk123@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: fsverity@lists.linux.dev
List-Id: <fsverity.lists.linux.dev>
List-Post: <mailto:fsverity@lists.linux.dev>
List-Help: <mailto:fsverity+help@lists.linux.dev>
List-Subscribe: <mailto:fsverity+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fsverity+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fsverity+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:09:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fsverity: circular deadlock on stacked fs-verity when
  max_active is lowered
--

commit 22b533f874706f415487b24065f0bdad9b5e0a29
Author: Shuai Wang <wangshuai12@xiaomi.com>

fsverity: export verification workqueue to sysfs

This commit adds WQ_SYSFS to fsverity_read_workqueue so userspace can adjust
its max_active limit through sysfs.

> diff --git a/fs/verity/verify.c b/fs/verity/verify.c
> index db8c350234bb7..e6395f3dca26c 100644
> --- a/fs/verity/verify.c
> +++ b/fs/verity/verify.c
> @@ -496,8 +496,8 @@ void __init fsverity_init_workqueue(void)
>  	 * latency on ARM64.
>  	 */
>  	fsverity_read_workqueue =3D alloc_workqueue("fsverity_read_queue",
> -						  WQ_HIGHPRI | WQ_PERCPU,
> -						  num_online_cpus());
> +						  WQ_HIGHPRI | WQ_PERCPU |
> +						  WQ_SYSFS, num_online_cpus());
>  	if (!fsverity_read_workqueue)
>  		panic("failed to allocate fsverity_read_queue");
>  }

[Severity: Medium]
Can lowering max_active on fsverity_read_queue cause a circular deadlock
when fs-verity filesystems are stacked?

fsverity_read_workqueue is a single global WQ_PERCPU workqueue shared by all
mounts, and max_active_store() allows lowering percpu_max_active to 1.  On a
loop-backed ext4 fs-verity mount over a lower ext4 fs-verity file,
ext4_dio_alignment() forces loop reads through the same workqueue:

CPU0                                   loop worker
----                                   -----------
upper bio completes
  fsverity_enqueue_verify_work()
    pwq->nr_active =3D 1 (max_active)
verify_data_block()
  read_merkle_tree_page()
    submits loop read, sleeps
                                       lo_rw_aio()
                                         read_iter() on backing file
                                           submits lower bio, sleeps
lower bio completes on CPU0
  fsverity_enqueue_verify_work()
    __queue_work()
      pwq_tryinc_nr_active() -> false
      parked on pwq->inactive_works    <-- deadlock

The upper worker holds CPU0's sole nr_active slot while sleeping on the loop
read, and the loop worker waits for the lower verification work to unlock
the backing folio.  Because the workqueue is WQ_PERCPU, the lower work
cannot activate or migrate off CPU0 until the upper worker finishes.

This permanently hangs the stacked read and all subsequent fs-verity
verification work queued on CPU0 until max_active is raised or the system
reboots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231115941.3371=
638-1-wszxk123@gmail.com?part=3D1
