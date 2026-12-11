Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008121;
	b=wloiCdVtcHoZg3sJxGZpw7sw6kEpzsANneMuU7rhzJilt/q/DWLr8hcKh4uWGQqca1Ua
	 wzj4IQEduALoeDb0viUPq3EXecJz1fXeJ503DbbWbg2noVjSVYC9oNASgzNA5qiZs0esX
	 OE2JDUeBDz1oxskPWbxvXMq/6irSNthftmiZTd8eTgFInhExVp29FbWFUww6xybX0TiCv
	 cEw0fY4Nm9Ahc9c5izk7uTxzhdRYTC8ErB2LjAnChnzesCDo/qiLH1SkEeHp4+gvSo5rD
	 j0iICVn2xYRe75r8qWnbLHGP5DgVxrOA1abPuTapWM+YcckDN8B/d/SFIyrcAVTHtlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008121;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dQKpw6Jr5676weqTjzb25pHzPZSA10HMbTvmFAvsSY4=;
	b=y5cSMn0FLyotDfzTtH3vx9EH9Hz+zplIgzrDmwQM5aILkOQrwKzPMFq1/IO1SGmhv1G1
	 TLLMO53XMz8NTOL5TXVY2WGVY4DIf+VV4VLn+4qFbh18ESoqdj5Cz6bX1U/MBoC/3XmWC
	 /VZuWjF4T9qiHpmF7VfpqUaFKReCvqSS+RfbYVJ3O0DpJgXLJG4uQ5GJDC+OLuWJvFQQO
	 sbEMktL3Q0Cdz44GqD6XSGd2tQsc8jbcHWGLiR1NT0H7kIdX5odsZN0XaPlSy43jkvA3/
	 zMHl2viOWuSl226Driut22no1JAOtv4JH2kZrELGq3ztp4VZx+0j7ZJJbLlgKWkZrQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ew1X69c8;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D621606A31A;
	Fri, 11 Dec 2026 16:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D621606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ew1X69c8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797008121; x=1828544121;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dQKpw6Jr5676weqTjzb25pHzPZSA10HMbTvmFAvsSY4=;
  b=ew1X69c8tCyxbBc2/yqX93R/bGddMfeLVBdLKqp1SwC/Y28aQZW70QuU
   8m2CZWm/s/Kw9v/q2nFduansgN5GEk8aFAgieRudagn0FTPBI5VK9F7VY
   D3qXD5aPX57GnLh3URkynSj/H64ulRAtJgnRO4O4OOTQtasC3ltIWsvtC
   yzR9PDEfwVzmWrVvgcicBF1+BTUhxCiNXeUkTUXjzZW8F7yq2lByNzrXX
   2ZveP8NeDv6+0EwSU4IMQHl+C0xSnOyBjKuLQ5HDmgEy/af75cqxLjmzF
   +OiOprgitVYHLabPBvpz8TFeaYw8834HErAfL9r5EHM08RRFxilQ46JQO
   A==;
X-CSE-ConnectionGUID: XFJ2FuJ9T4GjgzIV6o5SZQ==
X-CSE-MsgGUID: liqbRE5dRSC7wgJhPm/7dQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6079599"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6079599"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:55:20 -0800
X-CSE-ConnectionGUID: 4u/iF5LcRmaZmn1QbCfphA==
X-CSE-MsgGUID: 7SJEjQFISS2fTVON/QRL4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15914947"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 11 Dec 2026 08:55:19 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc3ts-00000000AFP-1ceX;
	Fri, 11 Dec 2026 16:55:16 +0000
Date: Sat, 12 Dec 2026 00:54:48 +0800
From: kernel test robot <lkp@intel.com>
To: Yu Kuai <yukuai@kernel.org>, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: oe-kbuild-all@lists.linux.dev, linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/raid1: use core discard handling
Message-ID: <20261212004300.fMiEs0Sm-lkp@intel.com>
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
config: x86_64-rhel-9.4-bpf (https://download.01.org/0day-ci/archive/20261212/20261212004300.fMiEs0Sm-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212004300.fMiEs0Sm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212004300.fMiEs0Sm-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/bitmap.h:8,
                    from include/linux/cpumask.h:11,
                    from arch/x86/include/asm/paravirt.h:19,
                    from arch/x86/include/asm/irqflags.h:100,
                    from include/linux/irqflags.h:18,
                    from include/linux/spinlock.h:59,
                    from include/linux/mmzone.h:8,
                    from include/linux/gfp.h:7,
                    from include/linux/slab.h:17,
                    from drivers/md/raid1.c:26:
   drivers/md/raid1.c: In function 'raid1_run':
>> drivers/md/raid1.c:3228:20: error: 'MD_FAST_DISCARD' undeclared (first use in this function); did you mean 'STAT_DISCARD'?
    3228 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
   include/linux/bitops.h:307:29: note: in definition of macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                             ^~
   drivers/md/raid1.c:3228:20: note: each undeclared identifier is reported only once for each function it appears in
    3228 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
   include/linux/bitops.h:307:29: note: in definition of macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                             ^~
   drivers/md/raid1.c: At top level:
   drivers/md/raid1.c:3429:10: error: 'struct md_personality' has no member named 'map_sector'; did you mean 'bitmap_sector'?
    3429 |         .map_sector     = raid1_map_sector,
         |          ^~~~~~~~~~
         |          bitmap_sector
   drivers/md/raid1.c:3429:27: error: initialization of 'int (*)(struct mddev *)' from incompatible pointer type 'sector_t (*)(struct mddev *, struct md_rdev *, sector_t)' {aka 'long long unsigned int (*)(struct mddev *, struct md_rdev *, long long unsigned int)'} [-Wincompatible-pointer-types]
    3429 |         .map_sector     = raid1_map_sector,
         |                           ^~~~~~~~~~~~~~~~
   drivers/md/raid1.c:3429:27: note: (near initialization for 'raid1_personality.run')
   drivers/md/raid1.c:3430:27: warning: initialized field overwritten [-Woverride-init]
    3430 |         .run            = raid1_run,
         |                           ^~~~~~~~~
   drivers/md/raid1.c:3430:27: note: (near initialization for 'raid1_personality.run')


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
