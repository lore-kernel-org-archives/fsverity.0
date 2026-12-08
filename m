Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715178;
	b=rh/QVADlWz+ac+9EH+WE84rPmvECZ+fsUaSA5V0rELcK2xYwFPXOMrsmXNem/K4e5P0m
	 +eb2Ai/WXgMVLRrf3+cVlX+gJtXIWAg/ZKpD612J8NQaxe/G9SlT2rTl0wUO1jLA1GEdt
	 3hoytImKWgNiuGrCvIBu1U/BdBZ8IbQr3UXwDh41yh3PQ+C57RKiym5GDb8ht6jQTvtke
	 qDmr87MXdoltGgrjNshF/F+04O43t24T0plknGuT5NMLYlKAe5O5BeJ6nx6lPAKe6mS7h
	 CFCZvQh6jCFZifI8mUr+AsWRYwwDq5KUrr6ggSSmdNe0R1PYUlM/9yWM1acKJbkGCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715178;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OffQMg/i6JwbOrgKQr7wgRA9grF+B+m+ADCL7tBcc6w=;
	b=q/RvxfeoQdgINPiSEqKfyKmHHGGVIwkiGh/gDjJRCPrNZH6hM3mKc/ORaHEdUd4poMKk
	 eG9/yReccPnncSR6lVhdUi1teciXZtt29w5k+S9sJf/WOWIldw4u5K492973UIDaeBJqz
	 urKAz0MLBXLxFj46KxZVpcIo8TyDxL2iLWsLQtptZYUd8DOJkj/LYOldOcfpwD2DaIp12
	 S/MgkSMPuH5XIhJNIoALBxShT1QHzhi0q38+NWcpFdGlisX1Edb0BX8Lm1wrQ/vqpencP
	 28MllXKrb9OER0gszfLRG7KWMP8v10aSr1h6vgil/odyAfBcciEokEnKBTHah4myTuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99399606A32D;
	Tue,  8 Dec 2026 07:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99399606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 63ED068CFE; Tue,  8 Dec 2026 08:32:52 +0100 (CET)
Date: Tue, 8 Dec 2026 08:32:51 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com,
	Christian Brauner <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 11/23] xfs: don't report dio_mem_align
 and dio_offset_align for fsverity files
Message-ID: <20261208073251.GA29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-12-aalbersh@kernel.org> <sashiko-outbox-255023@kernel.org>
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
In-Reply-To: <sashiko-outbox-255023@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 08:30:59PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should atomic write reporting also exclude fs-verity files?

I guess we could throw in the additional check, but given that direct
I/O isn't supported to start with, it feels at best like polishing.

Note that ext4 does report atomic limits for fsverity inodes as well,
so maybe the best is to change this in a follow up series for both.

