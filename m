Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988495;
	b=p8BzirZzToAU/5NcO6xiriURFYXpbv+xTFcbRCztGZwhHE10hopTCCnwh+hvly486c55
	 mj0V/D7Z89H9PIHa9S2SG9m69Ud3rcwME9N4Xc3HnVadBxVTS+8yYQ2uWn26+Ss89wfzM
	 H8oyLf/RNgwhlaeyRhCX4JQy7MHCaTZGkFH+crsj+cntD8Mdu3dKKNL6TcPAhaqY7uC0L
	 NNKBrTWfKwD+uuStKHqorOj5FzoWomR7jW7yUK9FmjXbvpUwerhAWEccWzK0KdJ4F1O/a
	 ufz4pMHSfOzJ4fH7ttJSTzrX7R5S2p20PtIMDMg6isIQLFsAStc1V6buhDRjHcFsYWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988495;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=t+Ms7OH7Yz+RgUw2x4QqUz7jj6Scmp2vVSuf0Zlw9fM=;
	b=bQdVL2h7T+g1SbAFC6sRQZG+hhfpQ3SDvDbFuWiL2TwGwIjXVdOPDUC9q7TmFur2d/Bx
	 FAeRryk6iLj6ki16FDW+1aBaCSVUUR6NFw4qjPz205REjY2V5MlY2euFKSX7wTjJxWlPY
	 Im58vUtpJA0hIf8mT2dco7a0wuxPdvGEYblfR8h8wzbQuEFqxfZr+Y8aV7YzmjE7pC7Co
	 GT9mzdL47Rm//HzqflpKxErK9r+Zw2IwMNyTBiykyJjt+EpzL+IrtV+fwnwO4GAROos+/
	 MaMSvRQWqxFWbPb1xkGC4bu+Iaq7MeCLLdC1v+ldzB4FldS7h38TCyjmVY9UTU0UKTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="lttn/rPo";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8046F606A330;
	Fri, 11 Dec 2026 11:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8046F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lttn/rPo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796988494; x=1828524494;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=t+Ms7OH7Yz+RgUw2x4QqUz7jj6Scmp2vVSuf0Zlw9fM=;
  b=lttn/rPoNO7anCTE5HbRRTIEtrDswEKEWeSGeGrBeygm3u56v4BtJ6ht
   uoOK8awL0GamIlLgMv2IMybkqWIFcXigejXAcUhExdCavsPi8h4ZkUkuk
   NpS/iVgtAiTcAk/f/V77At3P2rFFQiRQSjGk08qCf8sNXNkSi61p/+C6O
   B2dYizEfXv0NBuQzsN5Pa5eibe115hs1H2OVsH9yxCB+msRxo+yavRZFI
   cVoLvbgA5SSNIlMPESurxkHCD8oAMonB5BCjYlNFlxqWPWwBSQr6Lkymr
   zXK4GwFuScDoFWo7XEROxcvOWll9iDnKGF98wv9NhC/8bes88uSjU0ubs
   A==;
X-CSE-ConnectionGUID: 1OC/o0oTQDqlAN1DvPBaLA==
X-CSE-MsgGUID: NKf+EaM6Sq6UgNLdS2y6sA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6055283"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6055283"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:28:13 -0800
X-CSE-ConnectionGUID: EntQaNh2S269lvohYk89VQ==
X-CSE-MsgGUID: 2PEJkVHxT5+qUsl6rxOJ0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15611573"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 11 Dec 2026 03:28:10 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbynI-0000000097r-0wfj;
	Fri, 11 Dec 2026 11:28:08 +0000
Date: Fri, 11 Dec 2026 19:28:04 +0800
From: kernel test robot <lkp@intel.com>
To: Yu Kuai <yukuai@kernel.org>, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/raid1: use core discard handling
Message-ID: <20261211191333.Ry6c24E6-lkp@intel.com>
References: <20261210085356.413116-21-yukuai@kernel.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210085356.413116-21-yukuai@kernel.org>

Hi Yu,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on song-md/md-next v7.4-rc6 next-20261210]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Yu-Kuai/md-raid1-use-core-discard-handling/20261210-165351
base:   linus/master
patch link:    https://lore.kernel.org/r/20261210085356.413116-21-yukuai%40kernel.org
patch subject: [PATCH] md/raid1: use core discard handling
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261211/20261211191333.Ry6c24E6-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211191333.Ry6c24E6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211191333.Ry6c24E6-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/md/raid1.c:3228:13: error: use of undeclared identifier 'MD_FAST_DISCARD'; did you mean 'STAT_DISCARD'?
    3228 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
         |                    STAT_DISCARD
   include/linux/bitops.h:307:22: note: expanded from macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                             ^~
   include/linux/blk_types.h:457:2: note: 'STAT_DISCARD' declared here
     457 |         STAT_DISCARD,
         |         ^
>> drivers/md/raid1.c:3228:13: error: use of undeclared identifier 'MD_FAST_DISCARD'; did you mean 'STAT_DISCARD'?
    3228 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
         |                    STAT_DISCARD
   include/linux/bitops.h:307:48: note: expanded from macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                                                       ^~
   include/linux/blk_types.h:457:2: note: 'STAT_DISCARD' declared here
     457 |         STAT_DISCARD,
         |         ^
   drivers/md/raid1.c:3429:3: error: field designator 'map_sector' does not refer to any field in type 'struct md_personality'; did you mean 'bitmap_sector'?
    3429 |         .map_sector     = raid1_map_sector,
         |          ^~~~~~~~~~
         |          bitmap_sector
   drivers/md/md.h:798:9: note: 'bitmap_sector' declared here
     798 |         void (*bitmap_sector)(struct mddev *mddev, sector_t *offset,
         |                ^
   drivers/md/raid1.c:3429:16: error: incompatible function pointer types initializing 'void (*)(struct mddev *, sector_t *, unsigned long *)' (aka 'void (*)(struct mddev *, unsigned long long *, unsigned long *)') with an expression of type 'sector_t (struct mddev *, struct md_rdev *, sector_t)' (aka 'unsigned long long (struct mddev *, struct md_rdev *, unsigned long long)') [-Wincompatible-function-pointer-types]
    3429 |         .map_sector     = raid1_map_sector,
         |                           ^~~~~~~~~~~~~~~~
   4 errors generated.


vim +3228 drivers/md/raid1.c

  3154	
  3155	static int raid1_run(struct mddev *mddev)
  3156	{
  3157		struct r1conf *conf;
  3158		int i;
  3159		int ret;
  3160	
  3161		if (mddev->level != 1) {
  3162			pr_warn("md/raid1:%s: raid level not set to mirroring (%d)\n",
  3163				mdname(mddev), mddev->level);
  3164			return -EIO;
  3165		}
  3166		if (mddev->reshape_position != MaxSector) {
  3167			pr_warn("md/raid1:%s: reshape_position set but not supported\n",
  3168				mdname(mddev));
  3169			return -EIO;
  3170		}
  3171	
  3172		/*
  3173		 * copy the already verified devices into our private RAID1
  3174		 * bookkeeping area. [whatever we allocate in run(),
  3175		 * should be freed in raid1_free()]
  3176		 */
  3177		if (mddev->private == NULL)
  3178			conf = setup_conf(mddev);
  3179		else
  3180			conf = mddev->private;
  3181	
  3182		if (IS_ERR(conf))
  3183			return PTR_ERR(conf);
  3184	
  3185		if (!mddev_is_dm(mddev)) {
  3186			ret = raid1_set_limits(mddev);
  3187			if (ret) {
  3188				md_unregister_thread(mddev, &conf->thread);
  3189				if (!mddev->private)
  3190					raid1_free(mddev, conf);
  3191				return ret;
  3192			}
  3193		}
  3194	
  3195		mddev->degraded = 0;
  3196		for (i = 0; i < conf->raid_disks; i++)
  3197			if (conf->mirrors[i].rdev == NULL ||
  3198			    !test_bit(In_sync, &conf->mirrors[i].rdev->flags) ||
  3199			    test_bit(Faulty, &conf->mirrors[i].rdev->flags))
  3200				mddev->degraded++;
  3201		/*
  3202		 * RAID1 needs at least one disk in active
  3203		 */
  3204		if (conf->raid_disks - mddev->degraded < 1) {
  3205			md_unregister_thread(mddev, &conf->thread);
  3206			if (!mddev->private)
  3207				raid1_free(mddev, conf);
  3208			return -EINVAL;
  3209		}
  3210	
  3211		if (conf->raid_disks - mddev->degraded == 1)
  3212			mddev->resync_offset = MaxSector;
  3213	
  3214		if (mddev->resync_offset != MaxSector)
  3215			pr_info("md/raid1:%s: not clean -- starting background reconstruction\n",
  3216				mdname(mddev));
  3217		pr_info("md/raid1:%s: active with %d out of %d mirrors\n",
  3218			mdname(mddev), mddev->raid_disks - mddev->degraded,
  3219			mddev->raid_disks);
  3220	
  3221		/*
  3222		 * Ok, everything is just fine now
  3223		 */
  3224		rcu_assign_pointer(mddev->thread, conf->thread);
  3225		rcu_assign_pointer(conf->thread, NULL);
  3226		mddev->private = conf;
  3227		set_bit(MD_FAILFAST_SUPPORTED, &mddev->flags);
> 3228		assign_bit(MD_FAST_DISCARD, &mddev->flags,
  3229			   !mddev_is_clustered(mddev));
  3230	
  3231		md_set_array_sectors(mddev, raid1_size(mddev, 0, 0));
  3232	
  3233		ret = md_integrity_register(mddev);
  3234		if (ret)
  3235			md_unregister_thread(mddev, &mddev->thread);
  3236		return ret;
  3237	}
  3238	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
