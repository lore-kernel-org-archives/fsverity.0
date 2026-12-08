Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720186;
	b=zOJVYHdtqeynl0fPgVg8XFrvme5VfiUs3B1pnCVGNcEecLXyVBgsqHTXTSInsFmwBLFL
	 8H+EiXV8OC6dWURV9pWdlBRGArEoNkTRnBh3KPrXLS141BiOmuycuJbpEhHsK+E5ot0aG
	 CzbBpchXmmf+ss4F6vKUB3RSgkEpLADfE7lHM73XKIKQZdJ8qGjpwR/pkBcAcOMy8lufQ
	 Xqj/o+ftPUBW9dg30mJZFkoyUlQNuyjIL+9SuGUAHB5a0LhPgFRXyiiAikOW4JS8TaReE
	 TQlVYQXkSDXQO2yDV0aZrk8d0ejPIAlpCeroICthXYzqIo3jWNo9Gv+beEsyz/RoWCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720186;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aWyAI8oxTXyNOFLVk0OTDEH67k5wAnjEq6walWK9zIM=;
	b=3W0qjU3aPPR4fIybMvil3WDnVaSPtXG4okjrT+41vSyOBcDKVpVY613CyGID5b1dUJWx
	 KNfaDCsk2XVo49KGrRbW0Blafzk+8dudVQZTljFRM2SsdX6fhFto7Jq+UJt9EggNZLcMZ
	 qNQr8jcQKhaOEpBnSFEUJe6VDDf34vsAAP86rBR+U/05nmgBtCSja+1JXL88KmbV0SkPZ
	 wovw7jWmlBknktnX9c7z6qfsNPqrOtfUzRo5xbS5SuptvK6We79cB1jYV7cISwn5vpSec
	 ja+QGcB2C/KuZ0EF41QRHEdRueTuaWMNhJX+r1UR3i8gmGKOU+7FPj5gesBDf1ntxDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0EF606A31D;
	Tue,  8 Dec 2026 08:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 24A8468D05; Tue,  8 Dec 2026 09:56:21 +0100 (CET)
Date: Tue, 8 Dec 2026 09:56:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 03/23] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Message-ID: <20261208085620.GA32715@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-4-aalbersh@kernel.org> <sashiko-outbox-254754@kernel.org> <20261208071850.GA29145@lst.de> <axfDPJkhim0t5mU4@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axfDPJkhim0t5mU4@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 09:52:34AM +0100, Andrey Albershteyn wrote:
> On 2026-12-08 08:18:50, Christoph Hellwig wrote:
> > On Mon, Dec 07, 2026 at 06:39:29PM +0000, sashiko-bot@kernel.org wrote:
> > > [Severity: Low]
> > > Should I_VERITY_BUILDING also be registered with TRACE_DEFINE_ENUM()?
> > > 
> > > I_VERITY_BUILDING is an enum constant in enum inode_state_flags_enum rather
> > > than a macro, so TP_printk() stringifies it literally in writeback event
> > > format files.  Without TRACE_DEFINE_ENUM(), userspace parsers such as perf
> > > and trace-cmd cannot resolve its numeric value or decode the flag.
> > 
> > Yes, it probably should..
> > 
> 
> well, none of these flags is registered, I would prefer not to
> include it

Oh, right.  Let's ignore that for now, and maybe do it as a follow up.

