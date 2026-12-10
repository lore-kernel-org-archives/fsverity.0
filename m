Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915589;
	b=2qvBxGf0VY8aDnx+kqypw00QNMQ0y9aI2p1TDD6GIJLtQv4WwntqUv3GskUVZJYsNNrJ
	 RQHx4peZ1vTYR1g8G5fVEKqnjZRjEfJITpfFYEMxWyMbenQaWcLjfuL/Cc4JFYyhnXp/l
	 p0DaZOzOcizhQmNMpcUwC/Tdrfh3Yz1VXtXcVzpSJEbeFO2Ox7I0UR8dG8Ya7gF58tump
	 3SpS1m5AF/eEzPp0VzQs5ml+NuGJUrmKp/UFVCv3bP3iIEEdZAuFFAYYBXGB7u48Jl33l
	 KMqg9ZDwp4+19BKLD4EOfi/BFYhhkvzalcjEczMdGFHSMRn9tKaHSMIkarR/gjcUTXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915589;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=HE138IKsWkphwUPahQxZTp5/cT4JKmFpU3W6bxNA1XM=;
	b=rGIOtRSOTk0moo53AKkOKmjLfOQGR2o/dNYuQAT6OMPjpUOkPKDCGYCdzs6fHljZWmC1
	 ECKODEBuXmWM5Wj2PCcqRZoYWC3ao5KI/u+8zsroKdl/kwyLHip8aT4if7OgSH3gED/cC
	 NO+Sn8DwXj/COSTiHpgaGty9NnJx/nn/B1HaIDeWGNd7LKsWhPA/RCNgtfdnCnflUjhhB
	 KUQ/pCkP1WIUZvi+UHNjDlLhZ1lnqmNRz1AU7Oelq6Z5bRp6V87bBLWgIZ7iCLhu3f4QL
	 jUqStRdyH+54CHFpu+L922F6YA19n0ukc+S1MOgPWcsbbzp/A6WraA9y95Xex47SKeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2889B606A31A;
	Thu, 10 Dec 2026 15:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2889B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C619F68D0D; Thu, 10 Dec 2026 16:13:05 +0100 (CET)
Date: Thu, 10 Dec 2026 16:13:05 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261210151305.GD7297@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org> <20261208073749.GC29399@lst.de> <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <20261209081419.GA26497@lst.de> <axkWGWC16cAP9Ovl@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
X-Mailing-List: fsverity@lists.linux.dev
List-Id: <fsverity.lists.linux.dev>
List-Post: <mailto:fsverity@lists.linux.dev>
List-Help: <mailto:fsverity+help@lists.linux.dev>
List-Subscribe: <mailto:fsverity+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fsverity+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fsverity+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axkWGWC16cAP9Ovl@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 09, 2026 at 10:07:51AM +0100, Andrey Albershteyn wrote:
> > > I will fix other issues
> > 
> > From a quick look that discussion was all about the offload queue,
> > not the allocation for the ioend.  The offload looks like it's been
> > taken off just fine this round, but xfs_get_iomap_read_ops needs to
> > return a different iomap_read_ops that points to a different bio_set
> > so that there are no mempool allocation deadlocks as well.  I didn't
> > think of that earlier.
> > 
> 
> I think you're talking about different sashiko issue. This one is
> about fsverity metadata always doing double hop. First one is
> bio_completion_wq, second one fsverity_wq even if integrity is taken
> out of the equation.

Your're right.  I was talking about the mempool_alloc deadlock.
I guess the double hop can be easily avoіded by not setting the
complete in task flag for reads of the verity metadata.
