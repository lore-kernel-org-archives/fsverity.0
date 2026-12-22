Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927564;
	b=4NuK8TIqyjbaqtWzCfDwIpZPVeYSZ9wX0K7pFw8yrKQiDQec8od5W+FREA1wHUFIIjm4
	 tC6Au7xk6yPu4ogJZ315dBsIP7Q/tux0LmCQhr63zw7KtXaAYjHfTLwLS5hymGtNWD+TC
	 NaSfn/6bg0nM8bDLVkVd4exZjwAdHMJHn3gfei6VzWQjW7joHNl0AMaWuTq/kUmJ2k43i
	 3YNZ5Q1mLAouUMfkZAXLVZELm6zOtyG5Wf3qwV31AwsXe6b4FEzOtK6PS3/qBmG/uuTkt
	 XT8L96Z3eA/ncrVUewdHAOgeAxLmfS+YN2uBf+lODWvF8UXebV6M+FFtXSmGLO/2aJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927564;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6eRDtpiWLfCo9T1wBovW+X3oAteR4R7eaKb1pv/ib4o=;
	b=4ULqhvZ6ftIuHYlaWajbqAJRu2qJDuq5DwBONgeSN+onx3FfIsbZ42kjwc4CxjBn2FuV
	 YllQZjCq4YCLJh+8h/6gvqLOqLyd1kXlIAS8c6bjHLu5Fn6oF85sQA93UKRj3YnbZBCdl
	 KLXtkf/5wd9c2F8vib+2fdaiCy9Zhnkn/GjzTvErxdSxpP+Ioj1Do679vzNW46/jv6rN8
	 q4/IgJ9uou/fwbCuzw4CntSLA/jgXlNQqX7gRblgMo/ufKesTKBKgZJPEiENz6S7TTEd5
	 hyNaeGQLRCdmY3Wwm9JFmBkfmBWxsERG0ZpP8wH8To2eXD/MBJD7wgDc49QwKic5g8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1DB606A31A
	for <fsverity@lists.linux.dev>; Tue, 22 Dec 2026 08:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 71A8768D4E; Tue, 22 Dec 2026 09:19:20 +0100 (CET)
Date: Tue, 22 Dec 2026 09:19:20 +0100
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
Subject: Re: [PATCH v23 11/27] xfs: don't read-modify inode flags
Message-ID: <20261222081920.GA12315@lst.de>
References: <20261221174645.47242-1-aalbersh@kernel.org> <20261221174645.47242-12-aalbersh@kernel.org>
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
In-Reply-To: <20261221174645.47242-12-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

I think this should go into the xfs tree ASAP as a bug fix.

