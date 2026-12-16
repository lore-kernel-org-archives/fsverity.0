Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396928;
	b=Y1nDtI7RSbYPec3OjD5Do1+NJmZ+gHhNljasNMDIbKKPLnlSb3ZWN6AKf2kc1/1rpWSU
	 sR8wxPiVAQaOTk8VsFVZBe/UbOZLhtguvX+Ctwr2e2JLHM7MeG4rQCA3VKMpx6bp6RiYo
	 ugSBvM5XzaLiAN8VVL9S+V2dSZuLkPyFHk4WDZgmywW5DMeLOBGQkW2v4UMyRkp8cnuuU
	 WA4/SslaKdzKsLhuNhj2wFFrpFhrWiiVTIOc74s9ZrrLWBezFB4HQ3UTx5CsRufINzjJs
	 8I+iKcLxa2d9X9XDregxa1t0HzmEnbX9N9uFYAfr3riAut/8iuD+b41YOIj8tO/2MEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396928;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZAW2ahsRfFWFh9bfd/3v3rYIm+uh//R3UBgal0NPnSY=;
	b=FKrvZ/ZSvwzHNRXMpOLJDy9MVxot8MjDRX37cANn0m9FNm0glSl1zORT1hB/hqpue9eK
	 uN6kk1M4vYdxixdI1EJoXwIQ6y3toI1wuQn2ExQfg9TFKE3DXAAuuBvlftyhTATXRompG
	 3jy5TodG/FOxlw9PYZryUCJKIg4f+lHRehdpsrbxqChtZLHqy6BRY1FjR0pPhyQZz4YVU
	 +M17eaTnRz4hDz/O8Q6y7Pws1zv1GTPgJh+rQ77DxUfipeKiU7oYa1EujrsHdmBUn5D2E
	 cN/MtQSZ2cT+qaWd2i/5ih2cmsIV8K5k94S8XtpmjCvQj5dVEnzJb1YMaz8ytGSeL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O5I5MMNv;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46189606A321;
	Wed, 16 Dec 2026 04:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46189606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O5I5MMNv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797396928; x=1828932928;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZAW2ahsRfFWFh9bfd/3v3rYIm+uh//R3UBgal0NPnSY=;
  b=O5I5MMNv82Rfx+wU1uSyk4bExcgpBreVdUxuLWnCSlb4sqFF0CujRtga
   1LpR4xAgo18nb9FwGhiiJjoVvrZL2R9RsI/6rHVG6FOWSi3kNutLPPBMo
   EqeCj4eG+Sg66dt0Dd8tzgdIuKGIph8Lo0jGzI3DR5HwslwxwH7dHEeGB
   +LnscGN54mAnQ7KnVkSYflz+irqGCU3EQJteRYoI6a9YW6tMfr3Y+0T+H
   XqDRwhrXgkDoPWSXlwGthfq/mQg0xjHgcOqUOey6UwGpZIBpfdoDurc5H
   a9FX9JqQ6No0ElxwzYUSFRfQOfsEWlphqw2ss+tfnbvCxxtgUdkzJBjt5
   Q==;
X-CSE-ConnectionGUID: NIL2fz3XR86470YllcmGbg==
X-CSE-MsgGUID: v4Kmi8/vTHGRAu7A+1n+9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6347761"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6347761"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:55:27 -0800
X-CSE-ConnectionGUID: T9QlophMRcWoeUIxvTup/w==
X-CSE-MsgGUID: uy1eU0oUQ7mWfT4lmSd+Nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18868466"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 15 Dec 2026 20:55:24 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdh2v-00000000KP1-3OVT;
	Wed, 16 Dec 2026 04:55:21 +0000
Date: Wed, 16 Dec 2026 12:55:11 +0800
From: kernel test robot <lkp@intel.com>
To: Christoph Hellwig <hch@lst.de>, Eric Biggers <ebiggers@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Al Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: Re: [PATCH 2/3] fs: use fsverity_bio_complete_in_task for
 buffer_head fsverity processing
Message-ID: <20261216124545.tbhrMl2F-lkp@intel.com>
References: <20261214144609.436320-3-hch@lst.de>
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
In-Reply-To: <20261214144609.436320-3-hch@lst.de>

Hi Christoph,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on fsverity/for-next fsverity/for-current brauner-vfs/vfs.all linus/master v7.4-rc7 next-20261214]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Christoph-Hellwig/fs-use-fsverity_bio_complete_in_task-for-buffer_head-fsverity-processing/20261214-154541
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/20261214144609.436320-3-hch%40lst.de
patch subject: [PATCH 2/3] fs: use fsverity_bio_complete_in_task for buffer_head fsverity processing
config: x86_64-buildonly-randconfig-1000-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216124545.tbhrMl2F-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216124545.tbhrMl2F-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216124545.tbhrMl2F-lkp@intel.com/

All errors (new ones prefixed by >>):

   fs/buffer.c: In function 'bh_end_async_read':
>> fs/buffer.c:365:17: error: implicit declaration of function 'fsverity_bio_complete_in_task'; did you mean 'bio_complete_in_task'? [-Wimplicit-function-declaration]
     365 |                 fsverity_bio_complete_in_task(bio);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                 bio_complete_in_task


vim +365 fs/buffer.c

   350	
   351	/*
   352	 * I/O completion handler for block_read_full_folio() - folios
   353	 * which come unlocked at the end of I/O.
   354	 */
   355	static void bh_end_async_read(struct bio *bio)
   356	{
   357		struct buffer_head *bh = bio->bi_private;
   358		struct inode *inode = bh->b_folio->mapping->host;
   359		bool uptodate;
   360	
   361		/* Verify (with fsverity) if needed - needed by ext4. */
   362		if (!bio->bi_status && fsverity_active(inode) &&
   363		    bh->b_folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE)) {
   364			bio->bi_end_io = bh_verity_end_io;
 > 365			fsverity_bio_complete_in_task(bio);
   366			return;
   367		}
   368	
   369		uptodate = bio_endio_bh(bio, &bh);
   370		end_buffer_async_read(bh, uptodate);
   371	}
   372	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
