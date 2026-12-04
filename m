Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373344;
	b=21Ku8N+6OvRer9OpjzZCvGMbUxuxYw4B87CRjYSJEOvG0uUsIdGxkKTMqE8iD3iZqEg6
	 cV4qpV4HVbhPNM0xvtgUe+Jx6/CErc5RutcpnAvQIIH28ckKsxLTM9popXLXPzoG5i+v1
	 lJFyt6qSAONICWQpRLyLmuGqsdlSKP2dZY0LN7M6bWQgfpOB78bh2fs6jj+nSHCyQ4K4C
	 sQG3pHX8Kgme5KzUmuKON4erCwl/KdNDTRgfHL4ReWv6so8ZGvmyO8pxYQPl4KqMY5Kyw
	 bHex/fEBSYHNsQaesb3nfWpPWYQIIvceWJ2A9QpJtui5/l4f3hcA5sqGwqCwe9+rXaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373344;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=bms8o4Ku3QO0JoDiTXv8hwvhTcwHYfZaGFPj0VmLMTQ=;
	b=maDhlLndk6+O4Cg6IZz5pvio1Ol0GMPPmfd6d8QgRBRZ6kzhVgAYvxznukF3CohXb2a8
	 WSMuR4jkvcdTKU8wN2I4TTi7JRKOP1jFPZaXmkUYPOta+DewTts8H/egIrVxUgYILNFWo
	 cnto+dA2zpwUSDXOweDrcZ+BvkfcORutTvklK5QI8IKDrAn5PNHnLWSRkIotVD96iSQba
	 +GWUQiCqwFXPfIBwLiZufuG4CEx9YrgGlECWVXlpcvw4tX2n30MmBpTMRMZlyj4Rn3c5E
	 UaJTGIp7/kZNJqe5R/RjSxojzP+z63SGydzrTyaxBMOymlbbuL1RMwD3AY0mU1w2h3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B48B606A322;
	Fri,  4 Dec 2026 08:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B48B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E9A3568B05; Fri,  4 Dec 2026 09:35:40 +0100 (CET)
Date: Fri, 4 Dec 2026 09:35:40 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [PATCH v20 15/23] xfs: add XFS_BMAPI_UNWRITTEN to unmap
 unwritten extents in __xfs_bunmapi()
Message-ID: <20261204083540.GE18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-16-aalbersh@kernel.org> <sashiko-outbox-246296@kernel.org>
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
In-Reply-To: <sashiko-outbox-246296@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 02, 2026 at 05:09:18PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should skipped written extents count against nexts?
> 
> Jumping to skip falls through into nodelete and increments extno even
> though the extent was not modified:

We can safely skip them, although not skipping them isn't really a bug,
just less optimal code.  So if we can fix this easily, it would be good
to not account them.

