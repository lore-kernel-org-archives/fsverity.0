Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927602;
	b=O6yAEw5N/ExBM8w58q1lmW0LfJhrPpxa1oKocz7nwFGpBPKeFYtHqUN5uOuCdQpTBO72
	 c0Jx9HCW5M6ABbllltvTSJfiqUIXZM7ZDJLjXIUW6d6AcAHCEZs8enpUTYKaLDmlan0cH
	 JSIHg8z+FpA+IQ9gWA6mT2Al09a1nRiZwGj4gNc6mCiwPy82AiIgNnQr2KinohFrwpNgR
	 24l0yaledvYiUVD/YznQfhUfCvCh52GmF7ehIPrQ/DZ6EbrSZpApHHV/kJeR621B+AVy5
	 6GXfDGoWrTaXTqRLUF4XlizCz1BgL4aa6LyZgjjg4CktUS0SxFyJzLjnkVnWO/zy03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927602;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=kVaEZfaGp+JZAjC0ygkA9ri+fjyl6L6pqz5C5UdVtFs=;
	b=0rh+BXVYi6gU7bp84eHXugUhfUnLR2WAtlfIQ00SkRC79FjXThxgcQ/zxmKePePypyFY
	 R4fsrstzLG+UV7Jo3LLjUPRYoU0e7vWukg6EyhmmlK1kBPDYpuRiJMq9j0LgP2qYS0GcE
	 50XFErI0CDVyTAQraV4m7rmUQNUPGRTrd7AN8YaQ+C2mshvvFOPTBYAaia0ImLIF6Em90
	 PVg8aniRdFEIDaysKaGt3fsTEsDI1MJcBEj0/wWv8vu0dIMLO4bDabw4847NJwkb+qOkj
	 yi/er32K/m0/eksfoVbG2vI8i5On6UvXQjz9pu0rVoeoCjaBIE695f0ZgusEyBp3z9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E6E606A31A
	for <fsverity@lists.linux.dev>; Tue, 22 Dec 2026 08:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C849368D4E; Tue, 22 Dec 2026 09:19:58 +0100 (CET)
Date: Tue, 22 Dec 2026 09:19:58 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	Boris Burkov <boris@bur.io>, David Sterba <dsterba@suse.com>
Subject: Re: [PATCH v23 02/27] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Message-ID: <20261222081958.GB12315@lst.de>
References: <20261221174645.47242-1-aalbersh@kernel.org> <20261221174645.47242-3-aalbersh@kernel.org>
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
In-Reply-To: <20261221174645.47242-3-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 21, 2026 at 06:46:20PM +0100, Andrey Albershteyn wrote:
> The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> Filesystems could return verity status with GETFLAGS, attempting to then
> pass FS_VERITY_FL to SETFLAGS is not allowed.
> 
> The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> doesn't work on BTRFS for fsverity inodes.
> 
> Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> file that didn't have it before. This fixes get-modify-set loop for
> BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> file_get/setattr() path is fine here as this flag is cleared right
> before fileattr_set_prepare(). The future fsverity support in XFS would
> also need it.
> 
> Cc: Boris Burkov <boris@bur.io>
> Cc: David Sterba <dsterba@suse.com>
> Fixes: 146054090b08 ("btrfs: initial fsverity support")

What's the plan for this?  Should we get this and the constification
to Linus ASAP through the VFS tree?
