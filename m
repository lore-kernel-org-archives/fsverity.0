Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373132;
	b=O0edyVk8tXvgI1YMNXYkSxAOWL+HSLa0QeZ1co1Pu2ZQg/zFlKc8bJAFVW7fRz1thYjB
	 7hGTh7ZX6tliZ20ReETS1UMDDPz7+Zej/qo8RzH+YCB+rnDzKFZnXYGZz5Iywt3MZH286
	 /AL4HcfkoXOPJ9H7VbgRIS78RK9ySiYmVp5UEyzL4vI+xBUeN/ORouBMM6e3Gkb+M0ohS
	 UdeMZp1YUtUQE29ENkVxzTA9itKvOWV4xfSCdZaKYnDr8rPNewUGNfKme/YNRim+e61Zc
	 mNvsnV8TqZLxHDvvA50wGFmRJEyIMFZ27hhiRGT3ZMOFl3wOWyyp7PgagemKFbDu47w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373132;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=oWzsWwg+pEJXkW0CuKj6LEWWojk4vWRXJgndzn8XFyf8asgjAt89GccPnxNTcbafC7xh
	 kUo9m9YjpvugXWck34PHGblYpfnGi/ds4Hlbam6SULH9dQizqOF2FUzmPN54S2wNH3ToJ
	 DgqtsGXIIwjBKF0ioInUkpTXG5NlEx9l8a/6Nqodv6ma+DMDpVsBnumROk1IT3YgngqqC
	 eh2dSWeAywbep1b56ijUVRsBfDV+eNWwMbpEoVZXXrjBWRr01WGmQfhZG2T4IXdWmp3OD
	 NGfDkHUBq6y0i9ZyRAWX9KWE2/4pY/JcHVzhj5C+q0E1o1/Z2/zSkd4dzKZ84Hu24DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FD6606A32F
	for <fsverity@lists.linux.dev>; Fri,  4 Dec 2026 08:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FD6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3A66D68B05; Fri,  4 Dec 2026 09:32:08 +0100 (CET)
Date: Fri, 4 Dec 2026 09:32:07 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v20 08/23] f2fs: use I_VERITY_BUILDING instead of
 private flags
Message-ID: <20261204083207.GB18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-9-aalbersh@kernel.org>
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
In-Reply-To: <20261202165653.767961-9-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
