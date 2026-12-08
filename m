Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715919;
	b=xPCsNOsSnbCcWwW6DbakkWShpiH8mwSdjUIKdSMioder++C22gvlg+GHdiavSgcXnOZt
	 aUV688pH3lVknnOVjFxIbD45I2uTUxflGvSh5M7qolnDyeJ08kD4AcU9X1EdLGdd8RD5J
	 c+0AKnJa3prbRw+XGnq9utXoIn52hsrENHchPH8Glu4k1g2ufycV/hEApQKZWRteisr8J
	 jiGLJ2UEqkJlDEoYqU7Ew8bu9vfpbXs1qyey0/HqMgESWuUTnnhmf224Cpl3VDQGkLC35
	 OqqxeEuPgoq92Q8y6nyCW5gtEUUnhsClj+qAMxAgpcjaFg+VvNul5hH1qWKVQbrKNow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715919;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=N0O+VvWGdmxu3bOdwUKZSCYMYtQGhRhj7f+UEBEHxKBBduFol5EUna7l9RCmksX8at6O
	 jnXxlEXoutfpmSmDUyIHfEhWNN84WiwQsA49X3xyJA2LqAV+UqjXzHx2kcuzlP645hG/z
	 /cIxjKRM67l4OK2DxW4BHrgf5twXOP4IfUXNBwCV7JmuZZQzTa9C4FkFEvYSbDq6gDVs7
	 jXRY3Z5ayqVfNV3gR0d0djHSc6ZxhCqw5TmGBqGDCNxpVIb7F8jhjczmgtOxAMCntUPB5
	 T49bGFgNHSo8nTuvznG4XoZ/SSEFcWXc5qaZahymFqHMDaFeYznls+jCk/+MwsI0Stw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDBA606A32D
	for <fsverity@lists.linux.dev>; Tue,  8 Dec 2026 07:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9A1FC68CFE; Tue,  8 Dec 2026 08:45:14 +0100 (CET)
Date: Tue, 8 Dec 2026 08:45:13 +0100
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
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v21 17/23] xfs: reject reflinks that would modify
 fsverity inodes
Message-ID: <20261208074513.GF29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-18-aalbersh@kernel.org>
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
In-Reply-To: <20261207171031.147822-18-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

