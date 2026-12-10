Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943779;
	b=UQR5xYaTAlMfxoiOW2hBSvOgT9bMZQeMZhBR1JgvyB+lIDJPMTGKW98KhPDNzXiEn3Zt
	 o7J0KkhiOX4BoEwVO6MixuS/aJXDh95uacL8n0rZNv/GgTD17pwRcpTbx2euVgKomJU4R
	 0TxchO3f+SJZQDH2me4rtJfWwUhFlVuG5l+Ff8DfP7md+aV5t2n59k/xZ0+BCLwNdtFCU
	 8+dH84y8+yA8xJEHN3cHr9jczz/TpqqgC5rHwUO/jCUXpdC7RLpBFCcTwVcaq1Ssbw0VR
	 CTZ+jZ1TpL7Ih6O1ugH+exyxo+VrC601XRsjfSKGi+GXKOJ90XLD76wVaKQ45BNRmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GDuRqrFRaeaazM3+uUAKqVuInrXaDAaVP5vexHYNKks=;
	b=0d+x1aRnpaSOizMOp60cILHeBkCVmHdrXP56IsEUDZBJHZZGqKoqqAUcB6jywMWL10Bu
	 B897wqf36vZrwy4eVto2V5FpykC4gNFBbOOCMBEBlh1wbwtTGF6MjpiW/6BYrNFPvcEhT
	 VveBU7+7NZjwvFcEqQAq0GtoQxVASXpqy1XeboPr+zuirExkN/orl7vSm1961psH/+hCY
	 IxpRDeaACVJQ01x2t4bByOqEBL51rRmTbhgz8GUAstXlNR1vJJyzRjIlG7Iho+r0jsyYe
	 3U4BirO4DSQZL2Ti8ReF0bzX/nYKBk+W7YYKuKVQPxqLOpJvK8ErrsEuEw8aiV4wO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UP8K7m3R;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED933606A31D;
	Thu, 10 Dec 2026 23:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED933606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UP8K7m3R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796943775; x=1828479775;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GDuRqrFRaeaazM3+uUAKqVuInrXaDAaVP5vexHYNKks=;
  b=UP8K7m3Rc2hw2hvDGheG9ZACmiOJm1lXHxeFZzXeNxnvOoGv4CCrBO9j
   VguNjyk5mAHAxkXovi+eefZ140Uaexqa9ToUf4xY0DrKxOcMn/B9bUiTr
   LOHs+1GebgkKZukcmfPVK6npfPH6Lku5pkDNbelesiQ5A+glJU5EDgdpj
   IurPNs9a7jdht2LAZvN0XZsBYAItPWkyXghdPxx58ckCzJjj8A6M9zC4Y
   5Xi3uWzOjmCYz9ryt8Z+5fw/MPeD3ypl7CrNIipSG2npVBMIyowwYeUmg
   W625c7jQM/33qbjs+yQiqklbBjx3xXdJbRnRf24fCZN/g5PVif4C/AQle
   w==;
X-CSE-ConnectionGUID: jdMvJ79kRhSKv+CkeluOzA==
X-CSE-MsgGUID: Lo9lypNuQ4WCfRdxFWXy1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5947886"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5947886"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:02:53 -0800
X-CSE-ConnectionGUID: WYgi0tLgTH+Ht4sERc6ywQ==
X-CSE-MsgGUID: wp8fialRR3aBANemao08AQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15589295"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 15:02:52 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbnA1-000000007dL-0ZUQ;
	Thu, 10 Dec 2026 23:02:49 +0000
Date: Fri, 11 Dec 2026 07:02:38 +0800
From: kernel test robot <lkp@intel.com>
To: Yu Kuai <yukuai@kernel.org>, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/raid10: use core discard handling for near layouts
Message-ID: <20261211065435.973WZPy8-lkp@intel.com>
References: <20261210085356.413116-22-yukuai@kernel.org>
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
In-Reply-To: <20261210085356.413116-22-yukuai@kernel.org>

Hi Yu,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc6 next-20261210]
[cannot apply to song-md/md-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Yu-Kuai/md-raid10-use-core-discard-handling-for-near-layouts/20261210-165352
base:   linus/master
patch link:    https://lore.kernel.org/r/20261210085356.413116-22-yukuai%40kernel.org
patch subject: [PATCH] md/raid10: use core discard handling for near layouts
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261211/20261211065435.973WZPy8-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211065435.973WZPy8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211065435.973WZPy8-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/md/raid10.c:4047:13: error: use of undeclared identifier 'MD_FAST_DISCARD'; did you mean 'STAT_DISCARD'?
    4047 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
         |                    STAT_DISCARD
   include/linux/bitops.h:307:22: note: expanded from macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                             ^~
   include/linux/blk_types.h:457:2: note: 'STAT_DISCARD' declared here
     457 |         STAT_DISCARD,
         |         ^
>> drivers/md/raid10.c:4047:13: error: use of undeclared identifier 'MD_FAST_DISCARD'; did you mean 'STAT_DISCARD'?
    4047 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
         |                    STAT_DISCARD
   include/linux/bitops.h:307:48: note: expanded from macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                                                       ^~
   include/linux/blk_types.h:457:2: note: 'STAT_DISCARD' declared here
     457 |         STAT_DISCARD,
         |         ^
   drivers/md/raid10.c:5092:3: error: field designator 'map_sector' does not refer to any field in type 'struct md_personality'; did you mean 'bitmap_sector'?
    5092 |         .map_sector     = raid10_map_sector,
         |          ^~~~~~~~~~
         |          bitmap_sector
   drivers/md/md.h:798:9: note: 'bitmap_sector' declared here
     798 |         void (*bitmap_sector)(struct mddev *mddev, sector_t *offset,
         |                ^
   drivers/md/raid10.c:5092:16: error: incompatible function pointer types initializing 'void (*)(struct mddev *, sector_t *, unsigned long *)' (aka 'void (*)(struct mddev *, unsigned long long *, unsigned long *)') with an expression of type 'sector_t (struct mddev *, struct md_rdev *, sector_t)' (aka 'unsigned long long (struct mddev *, struct md_rdev *, unsigned long long)') [-Wincompatible-function-pointer-types]
    5092 |         .map_sector     = raid10_map_sector,
         |                           ^~~~~~~~~~~~~~~~~
   4 errors generated.


vim +4047 drivers/md/raid10.c

  3907	
  3908	static int raid10_run(struct mddev *mddev)
  3909	{
  3910		struct r10conf *conf;
  3911		int i, disk_idx;
  3912		struct raid10_info *disk;
  3913		struct md_rdev *rdev;
  3914		sector_t size;
  3915		sector_t min_offset_diff = 0;
  3916		int first = 1;
  3917		int ret = -EIO;
  3918	
  3919		if (mddev->private == NULL) {
  3920			conf = setup_conf(mddev);
  3921			if (IS_ERR(conf))
  3922				return PTR_ERR(conf);
  3923			mddev->private = conf;
  3924		}
  3925		conf = mddev->private;
  3926		if (!conf)
  3927			goto out;
  3928	
  3929		rcu_assign_pointer(mddev->thread, conf->thread);
  3930		rcu_assign_pointer(conf->thread, NULL);
  3931	
  3932		if (mddev_is_clustered(conf->mddev)) {
  3933			int fc, fo;
  3934	
  3935			fc = (mddev->layout >> 8) & 255;
  3936			fo = mddev->layout & (1<<16);
  3937			if (fc > 1 || fo > 0) {
  3938				pr_err("only near layout is supported by clustered"
  3939					" raid10\n");
  3940				goto out_free_conf;
  3941			}
  3942		}
  3943	
  3944		rdev_for_each(rdev, mddev) {
  3945			long long diff;
  3946	
  3947			disk_idx = rdev->raid_disk;
  3948			if (disk_idx < 0)
  3949				continue;
  3950			if (disk_idx >= conf->geo.raid_disks &&
  3951			    disk_idx >= conf->prev.raid_disks)
  3952				continue;
  3953			disk = conf->mirrors + disk_idx;
  3954	
  3955			if (test_bit(Replacement, &rdev->flags)) {
  3956				if (disk->replacement)
  3957					goto out_free_conf;
  3958				disk->replacement = rdev;
  3959			} else {
  3960				if (disk->rdev)
  3961					goto out_free_conf;
  3962				disk->rdev = rdev;
  3963			}
  3964			diff = (rdev->new_data_offset - rdev->data_offset);
  3965			if (!mddev->reshape_backwards)
  3966				diff = -diff;
  3967			if (diff < 0)
  3968				diff = 0;
  3969			if (first || diff < min_offset_diff)
  3970				min_offset_diff = diff;
  3971	
  3972			disk->head_position = 0;
  3973			first = 0;
  3974		}
  3975	
  3976		if (!mddev_is_dm(conf->mddev)) {
  3977			int err = raid10_set_queue_limits(mddev);
  3978	
  3979			if (err) {
  3980				ret = err;
  3981				goto out_free_conf;
  3982			}
  3983		}
  3984	
  3985		/* need to check that every block has at least one working mirror */
  3986		if (!enough(conf, -1)) {
  3987			pr_err("md/raid10:%s: not enough operational mirrors.\n",
  3988			       mdname(mddev));
  3989			goto out_free_conf;
  3990		}
  3991	
  3992		if (conf->reshape_progress != MaxSector) {
  3993			/* must ensure that shape change is supported */
  3994			if (conf->geo.far_copies != 1 &&
  3995			    conf->geo.far_offset == 0)
  3996				goto out_free_conf;
  3997			if (conf->prev.far_copies != 1 &&
  3998			    conf->prev.far_offset == 0)
  3999				goto out_free_conf;
  4000		}
  4001	
  4002		mddev->degraded = 0;
  4003		for (i = 0;
  4004		     i < conf->geo.raid_disks
  4005			     || i < conf->prev.raid_disks;
  4006		     i++) {
  4007	
  4008			disk = conf->mirrors + i;
  4009	
  4010			if (!disk->rdev && disk->replacement) {
  4011				/* The replacement is all we have - use it */
  4012				disk->rdev = disk->replacement;
  4013				disk->replacement = NULL;
  4014				clear_bit(Replacement, &disk->rdev->flags);
  4015			}
  4016	
  4017			if (!disk->rdev ||
  4018			    !test_bit(In_sync, &disk->rdev->flags)) {
  4019				disk->head_position = 0;
  4020				mddev->degraded++;
  4021				if (disk->rdev &&
  4022				    disk->rdev->saved_raid_disk < 0)
  4023					conf->fullsync = 1;
  4024			}
  4025	
  4026			if (disk->replacement &&
  4027			    !test_bit(In_sync, &disk->replacement->flags) &&
  4028			    disk->replacement->saved_raid_disk < 0) {
  4029				conf->fullsync = 1;
  4030			}
  4031		}
  4032	
  4033		if (mddev->resync_offset != MaxSector)
  4034			pr_notice("md/raid10:%s: not clean -- starting background reconstruction\n",
  4035				  mdname(mddev));
  4036		pr_info("md/raid10:%s: active with %d out of %d devices\n",
  4037			mdname(mddev), conf->geo.raid_disks - mddev->degraded,
  4038			conf->geo.raid_disks);
  4039		/*
  4040		 * Ok, everything is just fine now
  4041		 */
  4042		mddev->dev_sectors = conf->dev_sectors;
  4043		size = raid10_size(mddev, 0, 0);
  4044		md_set_array_sectors(mddev, size);
  4045		mddev->resync_max_sectors = size;
  4046		set_bit(MD_FAILFAST_SUPPORTED, &mddev->flags);
> 4047		assign_bit(MD_FAST_DISCARD, &mddev->flags,
  4048			   !mddev_is_clustered(mddev) &&
  4049			   conf->geo.far_copies == 1 && !conf->geo.far_offset);
  4050	
  4051		if (md_integrity_register(mddev))
  4052			goto out_free_conf;
  4053	
  4054		if (conf->reshape_progress != MaxSector) {
  4055			unsigned long before_length, after_length;
  4056	
  4057			before_length = ((1 << conf->prev.chunk_shift) *
  4058					 conf->prev.far_copies);
  4059			after_length = ((1 << conf->geo.chunk_shift) *
  4060					conf->geo.far_copies);
  4061	
  4062			if (max(before_length, after_length) > min_offset_diff) {
  4063				/* This cannot work */
  4064				pr_warn("md/raid10: offset difference not enough to continue reshape\n");
  4065				goto out_free_conf;
  4066			}
  4067			conf->offset_diff = min_offset_diff;
  4068	
  4069			clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
  4070			clear_bit(MD_RECOVERY_CHECK, &mddev->recovery);
  4071			set_bit(MD_RECOVERY_RESHAPE, &mddev->recovery);
  4072			set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
  4073		}
  4074	
  4075		return 0;
  4076	
  4077	out_free_conf:
  4078		md_unregister_thread(mddev, &mddev->thread);
  4079		raid10_free_conf(conf);
  4080		mddev->private = NULL;
  4081	out:
  4082		return ret;
  4083	}
  4084	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
