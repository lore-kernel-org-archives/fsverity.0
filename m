Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379877;
	b=KaQ+1NHXvgJUYrpjh9OIQR5ny1s7OSnVEacaltOsB13K2UhQowapF2LFyxqA0RI8/zQD
	 5KBBUTkF3CZWSyrd+lHPGvabpmRdSEdITQwvEWToBjYfFStSizPwf9b6Q7/JWwH+fsx6r
	 Dnbb75CmuQD1vl+3qsAMUMCr5gAAKMJUoQzCbY/r1zBp+Ctvi64pVmoNMiTaBLRuw2Ko5
	 nRI09sNgBZcJ26oWhEjkb3RxSlHpbXw26LvdyBKRU9uRumySlAKwiJIMlSiT3NDUQGgf2
	 N9ge40YLP4AR0yAsnjLAEDP4xGOP3cQQrQkvFfVciElUUPdpSpfRYFbLVx9DS+N1TuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379877;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iokllcAugRJNo5MI1AkTIIIHkq35Djxc7tJ8cVOkG+0=;
	b=ufaFoKSY8EfbXXp4qZMhfAB8DSmUyuitd9YaMmVwS4Ch8P8/bQvib12uqxuYzxf+WdKh
	 ZY7F81ZOl99v9K8FAQNWr9ugG8CLh4k2HVc2GtIqffiQ5IJTwJXggLz3YvghxM9//GVQl
	 6hdUuCFWPExS5eybO/Dz56WDN0qfHqppEdUvS6680oSxQDZ5ntdmlWV0H4OZc9SVxl0gS
	 XRZlhL1sT50P7ZT4dwLLVvM0nmA9rfhEymVIB8H4un9wxzazGn4Wo/vCnZgau59KK1Y1J
	 q9zzQGXxSb9/j4JTzxKMdsGG9mm3PqLFPOXsMHXWdIHbAaiXZSEsu1B0eUQvzJOrcCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UZgfzeuv;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B445606A31F;
	Wed, 16 Dec 2026 00:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B445606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UZgfzeuv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797379876; x=1828915876;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iokllcAugRJNo5MI1AkTIIIHkq35Djxc7tJ8cVOkG+0=;
  b=UZgfzeuvc3iI0X9WyOtk8Z1FaANs6fihijT2e4V7G5erMBuedEZYQrkX
   TnW9YLVGA1MO2+GKhAnYHM6Ai7tojkq/NjJdzcJep0MOPaNN7NkBcOfKD
   dThxxPzVNgiCqh5zW0DxhCDdwI/UgTyZjV5DgTWiWNBhZxwWgr4DwG3Ci
   76c36JWAtdxdL1b8eNPinBc3nbSms0dW6W7ej9NrNgmXoQXzZvQrNomOu
   qTX0I6HaDqwTquXYsyqiNKKbtENy9nYwzWNzj08RC9z3YkBs6zbzOcF+b
   yyPil+CnHMBVvcjJA02sGRPcMzMuOSDOfyZy8I+5Q7VUS1oJBypdvJ+Vz
   Q==;
X-CSE-ConnectionGUID: /+huh03MS3Gjv8bNxaGOBw==
X-CSE-MsgGUID: U1ufK1szSiSqGfytxOikYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445866"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6445866"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:11:16 -0800
X-CSE-ConnectionGUID: +vi1EBaKSBmASlZl2GGKJQ==
X-CSE-MsgGUID: fxTqdjFxRD+Xw96o1auAng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17279971"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 15 Dec 2026 16:11:14 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdcbu-00000000K2x-3H4t;
	Wed, 16 Dec 2026 00:11:10 +0000
Date: Wed, 16 Dec 2026 08:10:53 +0800
From: kernel test robot <lkp@intel.com>
To: Christoph Hellwig <hch@lst.de>, Eric Biggers <ebiggers@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Al Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: Re: [PATCH 3/3] ext4: use fsverity_bio_complete_in_task for read
 fsverity processing
Message-ID: <20261216080244.jCM35W04-lkp@intel.com>
References: <20261214144609.436320-4-hch@lst.de>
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
In-Reply-To: <20261214144609.436320-4-hch@lst.de>

Hi Christoph,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on fsverity/for-next fsverity/for-current brauner-vfs/vfs.all linus/master v7.4-rc7 next-20261214]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Christoph-Hellwig/fs-use-fsverity_bio_complete_in_task-for-buffer_head-fsverity-processing/20261214-154541
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/20261214144609.436320-4-hch%40lst.de
patch subject: [PATCH 3/3] ext4: use fsverity_bio_complete_in_task for read fsverity processing
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261216/20261216080244.jCM35W04-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216080244.jCM35W04-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216080244.jCM35W04-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/ext4/readpage.c:82:3: error: call to undeclared function 'fsverity_bio_complete_in_task'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      82 |                 fsverity_bio_complete_in_task(bio);
         |                 ^
   fs/ext4/readpage.c:82:3: note: did you mean '__bio_complete_in_task'?
   include/linux/bio.h:391:6: note: '__bio_complete_in_task' declared here
     391 | void __bio_complete_in_task(struct bio *bio);
         |      ^
   1 error generated.


vim +/fsverity_bio_complete_in_task +82 fs/ext4/readpage.c

    64	
    65	/*
    66	 * I/O completion handler for multipage BIOs.
    67	 *
    68	 * The mpage code never puts partial pages into a BIO (except for end-of-file).
    69	 * If a page does not map to a contiguous run of blocks then it simply falls
    70	 * back to block_read_full_folio().
    71	 *
    72	 * Why is this?  If a page's completion depends on a number of different BIOs
    73	 * which can complete in any order (or at the same time) then determining the
    74	 * status of that page is hard.  See end_buffer_async_read() for the details.
    75	 * There is no point in duplicating all that complexity.
    76	 */
    77	static void mpage_end_io(struct bio *bio)
    78	{
    79		if (IS_ENABLED(CONFIG_FS_VERITY) && bio->bi_private &&
    80		    !bio->bi_status) {
    81			bio->bi_end_io = ext4_verity_end_io;
  > 82			fsverity_bio_complete_in_task(bio);
    83			return;
    84		}
    85		__read_end_io(bio);
    86	}
    87	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
