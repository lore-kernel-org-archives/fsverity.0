Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714343;
	b=NqtO/4hipAdNmOK4hdr/Ybqi/ZLFaQxJe9lva5vL5qMjHoUndRG2PyiZX1cAUtbuwm+/
	 6wehw7kvpfKHLM54MHZugV975ioO9t3MMukLNYEfahnnskhvJ7OLLVIGSZG5dCimvFxzz
	 sgwZYg7PYBFfvMdDebCR5XTDOmpetZbbliln/M9oZ46Jkb8LEuTAfqAU45i1F23MJYoBl
	 nsO+Rm7Mqm5kHqrn9UUIDP8zan/XjhoyiJuQ9PHFbJ707w+YM059i+pyifsRQAKqTuRGb
	 u3AD9Bry2OyIWYaTWT3FyEwKj+6DaiLRIuAAQhWXwuwpFTnt0owIe741u/0VWYED2sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714343;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=f7KIv2LivnOVAmS/BOzM6XWWYr+S4/LBrP31W9vzYsw=;
	b=raIkQNX3XVyKzwVb6dPZ3jpi1lHI2LwscwKYmDQzO/8f3/92T6EGN8nKut7BDzukmDxT
	 UJ4CudqODCTuIfkxLyWJWYRKhItaWqqhR791OenWkrBufuTMio0vLvCrPy7yL7EXnqWHH
	 2r1uPBnguRMWO0jEkCflafkqXgGaWa5oqAjL8sSO1TcdTfwtaC/a/2BA/oIj2bqz56jxb
	 sibZGiqigZ6XhGhCQRfK8z5xHupZjgmkNadKydxdWx7WDxxL0RrpKEOL53uHenSKwAwBw
	 Bh/jyHVV7d5e1RxaT7mX95c9QoFuOIIAJzueFdvZg4J68EVPOlyjJmSi4SWaoQVtCvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FAD606A32D;
	Tue,  8 Dec 2026 07:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0CC9468CFE; Tue,  8 Dec 2026 08:18:51 +0100 (CET)
Date: Tue, 8 Dec 2026 08:18:50 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 03/23] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Message-ID: <20261208071850.GA29145@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-4-aalbersh@kernel.org> <sashiko-outbox-254754@kernel.org>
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
In-Reply-To: <sashiko-outbox-254754@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 06:39:29PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should I_VERITY_BUILDING also be registered with TRACE_DEFINE_ENUM()?
> 
> I_VERITY_BUILDING is an enum constant in enum inode_state_flags_enum rather
> than a macro, so TP_printk() stringifies it literally in writeback event
> format files.  Without TRACE_DEFINE_ENUM(), userspace parsers such as perf
> and trace-cmd cannot resolve its numeric value or decode the flag.

Yes, it probably should..

