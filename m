Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234538;
	b=AaKFEO7Bfk0u4z3NlRiBvURwdjRDp45SYb02B/2V44y9CfYaeloUf+NSkbZBKQW7z/Q3
	 qlgrHi3V6DgaL6qId1kIqPBAwFUjXyLAntKw489VPxlFudQS/SmoUQ/dOjZ7ldCmTKElO
	 snOwSnhAQYxPMXryo0ElpLD7J4TtWwZOOYEBZTlWtDcc8vFq2z7oOPIUvHjLjnPRPEa7+
	 9+6Hx3NCdOo3KkSNhQtl5PsZwSPCEv5jPBGKUEiGjmlh+KU+/IZxiQVLg2RvGPKjLt+x2
	 uNItepZxGkYjG2aQZzBnzwRZTEjqCRvTqfYkEa6q+Z4Pn8071JEJif6YQf8ARRBLzoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234538;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=bncTKyQqV5Z6RRE4yvAcBRQqz+cVkWdBLegcaVwQRbj2gQ/J2UjpfBjNOjykD59DMaeU
	 Li2Xe7lwC0riA4dBOp1DXwgz/NVUpstGUxoP4G1wXZzfddTWllD9XVDzobNy6qfzvJdso
	 aar9Qpo41/hYgpuJk9HdSUTHvJHQG1AfnXmmed1tMaEtusCKkiNHjBKjbkY/JHx8vur0M
	 MUc1aoHrDs00s1ZUCyyAAgnFQjP8drIMuhnaYmIW64510XgNwRCxWCVavh53w2N4pQfgl
	 pL4pRSoZ0MZioKmI2Nt47UV4E928PXNacwCv3zM0Jz+t/JMJUhdACF4wLH8EayJ7KDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0293D606A327
	for <fsverity@lists.linux.dev>; Mon, 14 Dec 2026 07:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0293D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E75F868BEB; Mon, 14 Dec 2026 08:48:54 +0100 (CET)
Date: Mon, 14 Dec 2026 08:48:54 +0100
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
Subject: Re: [PATCH v22 16/26] xfs: handle fsverity I/O in write/read path
Message-ID: <20261214074854.GG8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-17-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-17-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

