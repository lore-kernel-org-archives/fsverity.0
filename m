Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238174;
	b=IqT7cz+5w+vrdOggaO80CP4uiDB8/tI7pEYSKmisbxiXNNsagpC1G/VlNVVBUwF7Akvw
	 j7ktxulYwwfx613jE/dic9wPi3vFktZRCoz+kOmMdID/mrkxt4cRKnTxAOjIxGkWUEM3W
	 y/hV70Tjks0o7PgK1NJvOWuyq8HzKcJjNsDc617FWI3cdsJY/Svim/OwSocix5+jQXSmF
	 ma69elDQq1A7aimrdOSIFzPtcXr1x/EKwyKmq8POxTEgh86uqbHSkSO0GdxN5AZJpjuKm
	 o73M97c0loOTo1u80sUhspTgtFPZ1YvQ+0WX5/xqlibs1vtTX2tlog3lQZOGUIvWopw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238174;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=RGLX25ylbTBRB3M8XqPsLO9yU8aQSXwX3kLnNwsok0E=;
	b=HiXznwqz1leLZWefYU1HfkwiY/ENfmuZteRZiDXw5gS+/v8ZaJxVZB/vX1bhwfli/07S
	 bIAfDiCuPFTdn5obufRz+J2Xn9SDkxHmYUPG1X6g5HCEYRL+wxR5O/JvoywVh17Fj94YK
	 txZLMl6QCxvq0Hf/v0Wg2/Cfv5+qVWRW9Llxhq+TJ9wqaDXnvEQyq9vHnihRg72yqpSMH
	 dsbu2Spruld6xVrhYaf+q3Q405Gcb3QRnPB3fllKBbEWDcGdCwinzsnKfdOvgNjUYKwz+
	 uJ2fjWLsCIhYkJnnejku+qRysDRlFRli0uNdlq+XEBaQwuY9mJSs+nGzGcLgD49OCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9544F606A327
	for <fsverity@lists.linux.dev>; Mon, 14 Dec 2026 08:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9544F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5818A68C7B; Mon, 14 Dec 2026 09:49:30 +0100 (CET)
Date: Mon, 14 Dec 2026 09:49:29 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 04/26] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Message-ID: <20261214084929.GB10118@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-5-aalbersh@kernel.org> <20261214074455.GA8589@lst.de> <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 09:45:07AM +0100, Andrey Albershteyn wrote:
> Yes, but make sense for me to still have to return early. On a large
> file calling enable() again would return immediately instead of
> waiting for the original enable() to finish and then just fail. The
> early return here is probably a much more common than the race found.

True.  Maybe add a comment that it is intentionally racy?
