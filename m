Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964996;
	b=SqAluHWWSvXxmzmvZSdSmhNLHVpAZw4648HG11aVbnkClN0x1I2MW67Xlw78QNPP4JP6
	 zAo2p+HOb2IRooZ8ldXh84D3AMEHrCBNEYtJw4WA4qEFQFp3jiigen5kj6rRDaw2ccFU/
	 0PYZ1owl23IsVjXsSnmVNO3Xp2lSOy6TS5s6+8afyMwAw1J/oAFOr+3zR0xXfh7UiH8Yq
	 jwhe50h9kTKgiCBM29ICiacfbi9v9mr+QV3kXXlBSF/HGqN946vkupy49YSIq6R6icc0z
	 ZXcLgUpJ3uMtNtGFafTHGW0KrrznLL1cOvbjYj2UHE2OcJC7/PRvjVZVz1tS8FJCjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=s8ZWAlYXkDQL/T1YuRg3YMO3/VBWRtpb1xqzHi6imV8=;
	b=3mHogvKn/TBVAOiS/0Sa2XgRqfy4BgauNBQ/KbOB2tFwwUem3hQKmvDjCshTEdtnHpwz
	 JFNhexX7zZyTblyDV6j3aX7NqVewHdXBmjpZMr+THEZRZPQCGS01mux1H8eRX3WqGPq5c
	 RB3CjZkSEITEKtvAwHmsB4MoBdNiDuiajtRaMRyj5NULe/vo09fpyBliGccRJvFC27ArS
	 SgAnJlCSwi5zLwmvYeBkjMIJl577hw49GxDtGAEKjfjlBFxBWxkkqzQdbL848Kd90KDZx
	 ih/BBE67PNhnbWr/aq20oiAJ/p/A0cqxuJnj9qX4h1tOjXdOh9MHyERBL3zU/ZPkw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fNLZRwGk;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19A6606A31A;
	Fri, 11 Dec 2026 04:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fNLZRwGk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796964995; x=1828500995;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s8ZWAlYXkDQL/T1YuRg3YMO3/VBWRtpb1xqzHi6imV8=;
  b=fNLZRwGk0iwcv5Vm6+t0B0TLw8GU+j0Pia0W4BGdweKR2N5x3WM3+V52
   5qZ2Jw+PTrzgFir+XzXKMDY0uq0boGT6RMZKNh5SA7ZuIF9IJzS93lm+7
   0sPuLCm2PQitshgsI79J2Eu9j6R/R62pJ7KaRNY80/p5+CbK2btgTpIS6
   SCrGHD+N8UXRSD5RERMK/OGhFcYSG1GQmDonIobzn2GA8/9gg0NZ1B6+9
   PL1r9SKpUDdhFqepQsQaweH9irHuyGGcTmGxJ5yEIwHUXYYoTjmCqFMWh
   /4Z64QVs5Q1z81I3Z2SCWOJh5ZCEZLAOv1Oq+4GXSfUK5CjEDoD4hnh3F
   w==;
X-CSE-ConnectionGUID: E26Rq+1GR6KrnFkFOaKbLQ==
X-CSE-MsgGUID: Y8i+MjsEQBO7eUFMCPKaJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5960856"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5960856"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 20:56:34 -0800
X-CSE-ConnectionGUID: J7PGOUXRRfeLigVULdwzWw==
X-CSE-MsgGUID: l3xRPL0jRmO/xmtdeQoMrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15877315"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 20:56:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbsgH-000000008Pj-07xn;
	Fri, 11 Dec 2026 04:56:29 +0000
Date: Fri, 11 Dec 2026 12:56:18 +0800
From: kernel test robot <lkp@intel.com>
To: Yu Kuai <yukuai@kernel.org>, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/raid5: use core discard handling for RAID5 and RAID6
Message-ID: <20261211124839.Rc20Ykcv-lkp@intel.com>
References: <20261210085356.413116-23-yukuai@kernel.org>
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
In-Reply-To: <20261210085356.413116-23-yukuai@kernel.org>

Hi Yu,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc6 next-20261210]
[cannot apply to song-md/md-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Yu-Kuai/md-raid5-use-core-discard-handling-for-RAID5-and-RAID6/20261210-165353
base:   linus/master
patch link:    https://lore.kernel.org/r/20261210085356.413116-23-yukuai%40kernel.org
patch subject: [PATCH] md/raid5: use core discard handling for RAID5 and RAID6
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261211/20261211124839.Rc20Ykcv-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211124839.Rc20Ykcv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211124839.Rc20Ykcv-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/md/raid5.c:4335:7: warning: variable 'qread' set but not used [-Wunused-but-set-variable]
    4335 |                 int qread =0;
         |                     ^
>> drivers/md/raid5.c:8316:13: error: use of undeclared identifier 'MD_FAST_DISCARD'; did you mean 'STAT_DISCARD'?
    8316 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
         |                    STAT_DISCARD
   include/linux/bitops.h:307:22: note: expanded from macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                             ^~
   include/linux/blk_types.h:457:2: note: 'STAT_DISCARD' declared here
     457 |         STAT_DISCARD,
         |         ^
>> drivers/md/raid5.c:8316:13: error: use of undeclared identifier 'MD_FAST_DISCARD'; did you mean 'STAT_DISCARD'?
    8316 |         assign_bit(MD_FAST_DISCARD, &mddev->flags,
         |                    ^~~~~~~~~~~~~~~
         |                    STAT_DISCARD
   include/linux/bitops.h:307:48: note: expanded from macro 'assign_bit'
     307 |         ((value) ? set_bit((nr), (addr)) : clear_bit((nr), (addr)))
         |                                                       ^~
   include/linux/blk_types.h:457:2: note: 'STAT_DISCARD' declared here
     457 |         STAT_DISCARD,
         |         ^
   drivers/md/raid5.c:9297:3: error: field designator 'map_sector' does not refer to any field in type 'struct md_personality'; did you mean 'bitmap_sector'?
    9297 |         .map_sector     = raid5_map_sector,
         |          ^~~~~~~~~~
         |          bitmap_sector
   drivers/md/md.h:798:9: note: 'bitmap_sector' declared here
     798 |         void (*bitmap_sector)(struct mddev *mddev, sector_t *offset,
         |                ^
   drivers/md/raid5.c:9297:16: error: incompatible function pointer types initializing 'void (*)(struct mddev *, sector_t *, unsigned long *)' (aka 'void (*)(struct mddev *, unsigned long long *, unsigned long *)') with an expression of type 'sector_t (struct mddev *, struct md_rdev *, sector_t)' (aka 'unsigned long long (struct mddev *, struct md_rdev *, unsigned long long)') [-Wincompatible-function-pointer-types]
    9297 |         .map_sector     = raid5_map_sector,
         |                           ^~~~~~~~~~~~~~~~
   drivers/md/raid5.c:9316:19: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
    9316 |         .bitmap_sector  = raid5_bitmap_sector,
         |                           ^~~~~~~~~~~~~~~~~~~
   drivers/md/raid5.c:9297:16: note: previous initialization is here
    9297 |         .map_sector     = raid5_map_sector,
         |                           ^~~~~~~~~~~~~~~~
   drivers/md/raid5.c:9331:3: error: field designator 'map_sector' does not refer to any field in type 'struct md_personality'; did you mean 'bitmap_sector'?
    9331 |         .map_sector     = raid5_map_sector,
         |          ^~~~~~~~~~
         |          bitmap_sector
   drivers/md/md.h:798:9: note: 'bitmap_sector' declared here
     798 |         void (*bitmap_sector)(struct mddev *mddev, sector_t *offset,
         |                ^
   drivers/md/raid5.c:9331:16: error: incompatible function pointer types initializing 'void (*)(struct mddev *, sector_t *, unsigned long *)' (aka 'void (*)(struct mddev *, unsigned long long *, unsigned long *)') with an expression of type 'sector_t (struct mddev *, struct md_rdev *, sector_t)' (aka 'unsigned long long (struct mddev *, struct md_rdev *, unsigned long long)') [-Wincompatible-function-pointer-types]
    9331 |         .map_sector     = raid5_map_sector,
         |                           ^~~~~~~~~~~~~~~~
   drivers/md/raid5.c:9350:19: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
    9350 |         .bitmap_sector  = raid5_bitmap_sector,
         |                           ^~~~~~~~~~~~~~~~~~~
   drivers/md/raid5.c:9331:16: note: previous initialization is here
    9331 |         .map_sector     = raid5_map_sector,
         |                           ^~~~~~~~~~~~~~~~
   3 warnings and 6 errors generated.


vim +8316 drivers/md/raid5.c

  8023	
  8024	static int raid5_run(struct mddev *mddev)
  8025	{
  8026		struct r5conf *conf;
  8027		int dirty_parity_disks = 0;
  8028		struct md_rdev *rdev;
  8029		struct md_rdev *journal_dev = NULL;
  8030		sector_t reshape_offset = 0;
  8031		int i;
  8032		long long min_offset_diff = 0;
  8033		int first = 1;
  8034		int ret = -EIO;
  8035	
  8036		if (mddev->resync_offset != MaxSector)
  8037			pr_notice("md/raid:%s: not clean -- starting background reconstruction\n",
  8038				  mdname(mddev));
  8039	
  8040		rdev_for_each(rdev, mddev) {
  8041			long long diff;
  8042	
  8043			if (test_bit(Journal, &rdev->flags)) {
  8044				journal_dev = rdev;
  8045				continue;
  8046			}
  8047			if (rdev->raid_disk < 0)
  8048				continue;
  8049			diff = (rdev->new_data_offset - rdev->data_offset);
  8050			if (first) {
  8051				min_offset_diff = diff;
  8052				first = 0;
  8053			} else if (mddev->reshape_backwards &&
  8054				 diff < min_offset_diff)
  8055				min_offset_diff = diff;
  8056			else if (!mddev->reshape_backwards &&
  8057				 diff > min_offset_diff)
  8058				min_offset_diff = diff;
  8059		}
  8060	
  8061		if ((test_bit(MD_HAS_JOURNAL, &mddev->flags) || journal_dev) &&
  8062		    (mddev->bitmap_info.offset || mddev->bitmap_info.file)) {
  8063			pr_notice("md/raid:%s: array cannot have both journal and bitmap\n",
  8064				  mdname(mddev));
  8065			return -EINVAL;
  8066		}
  8067	
  8068		if (mddev->reshape_position != MaxSector) {
  8069			/* Check that we can continue the reshape.
  8070			 * Difficulties arise if the stripe we would write to
  8071			 * next is at or after the stripe we would read from next.
  8072			 * For a reshape that changes the number of devices, this
  8073			 * is only possible for a very short time, and mdadm makes
  8074			 * sure that time appears to have past before assembling
  8075			 * the array.  So we fail if that time hasn't passed.
  8076			 * For a reshape that keeps the number of devices the same
  8077			 * mdadm must be monitoring the reshape can keeping the
  8078			 * critical areas read-only and backed up.  It will start
  8079			 * the array in read-only mode, so we check for that.
  8080			 */
  8081			sector_t here_new, here_old;
  8082			int old_disks;
  8083			int max_degraded = (mddev->level == 6 ? 2 : 1);
  8084			int min_disks = min_raid_disks(mddev->level);
  8085			int chunk_sectors;
  8086			int new_data_disks;
  8087	
  8088			if (journal_dev) {
  8089				pr_warn("md/raid:%s: don't support reshape with journal - aborting.\n",
  8090					mdname(mddev));
  8091				return -EINVAL;
  8092			}
  8093	
  8094			if (mddev->new_level != mddev->level) {
  8095				pr_warn("md/raid:%s: unsupported reshape required - aborting.\n",
  8096					mdname(mddev));
  8097				return -EINVAL;
  8098			}
  8099			old_disks = mddev->raid_disks - mddev->delta_disks;
  8100			if (mddev->raid_disks < min_disks || old_disks < min_disks) {
  8101				pr_warn("md/raid:%s: invalid reshape disks (%d -> %d, min %d)\n",
  8102					mdname(mddev), old_disks, mddev->raid_disks,
  8103					min_disks);
  8104				return -EINVAL;
  8105			}
  8106			/* reshape_position must be on a new-stripe boundary, and one
  8107			 * further up in new geometry must map after here in old
  8108			 * geometry.
  8109			 * If the chunk sizes are different, then as we perform reshape
  8110			 * in units of the largest of the two, reshape_position needs
  8111			 * be a multiple of the largest chunk size times new data disks.
  8112			 */
  8113			here_new = mddev->reshape_position;
  8114			chunk_sectors = max(mddev->chunk_sectors, mddev->new_chunk_sectors);
  8115			new_data_disks = mddev->raid_disks - max_degraded;
  8116			if (sector_div(here_new, chunk_sectors * new_data_disks)) {
  8117				pr_warn("md/raid:%s: reshape_position not on a stripe boundary\n",
  8118					mdname(mddev));
  8119				return -EINVAL;
  8120			}
  8121			reshape_offset = here_new * chunk_sectors;
  8122			/* here_new is the stripe we will write to */
  8123			here_old = mddev->reshape_position;
  8124			sector_div(here_old, chunk_sectors * (old_disks-max_degraded));
  8125			/* here_old is the first stripe that we might need to read
  8126			 * from */
  8127			if (mddev->delta_disks == 0) {
  8128				/* We cannot be sure it is safe to start an in-place
  8129				 * reshape.  It is only safe if user-space is monitoring
  8130				 * and taking constant backups.
  8131				 * mdadm always starts a situation like this in
  8132				 * readonly mode so it can take control before
  8133				 * allowing any writes.  So just check for that.
  8134				 */
  8135				if (abs(min_offset_diff) >= mddev->chunk_sectors &&
  8136				    abs(min_offset_diff) >= mddev->new_chunk_sectors)
  8137					/* not really in-place - so OK */;
  8138				else if (mddev->ro == 0) {
  8139					pr_warn("md/raid:%s: in-place reshape must be started in read-only mode - aborting\n",
  8140						mdname(mddev));
  8141					return -EINVAL;
  8142				}
  8143			} else if (mddev->reshape_backwards
  8144			    ? (here_new * chunk_sectors + min_offset_diff <=
  8145			       here_old * chunk_sectors)
  8146			    : (here_new * chunk_sectors >=
  8147			       here_old * chunk_sectors + (-min_offset_diff))) {
  8148				/* Reading from the same stripe as writing to - bad */
  8149				pr_warn("md/raid:%s: reshape_position too early for auto-recovery - aborting.\n",
  8150					mdname(mddev));
  8151				return -EINVAL;
  8152			}
  8153			pr_debug("md/raid:%s: reshape will continue\n", mdname(mddev));
  8154			/* OK, we should be able to continue; */
  8155		} else if (mddev->level != mddev->new_level ||
  8156			   mddev->layout != mddev->new_layout ||
  8157			   mddev->chunk_sectors != mddev->new_chunk_sectors ||
  8158			   mddev->delta_disks != 0) {
  8159			/* No reshape is in progress, but the array describes one.
  8160			 * The superblock validators do not cross-check these against
  8161			 * reshape_position, so this is reachable from disk.
  8162			 */
  8163			pr_warn("md/raid:%s: inconsistent reshape state - aborting.\n",
  8164				mdname(mddev));
  8165			return -EINVAL;
  8166		}
  8167	
  8168		if (test_bit(MD_HAS_JOURNAL, &mddev->flags) &&
  8169		    test_bit(MD_HAS_PPL, &mddev->flags)) {
  8170			pr_warn("md/raid:%s: using journal device and PPL not allowed - disabling PPL\n",
  8171				mdname(mddev));
  8172			clear_bit(MD_HAS_PPL, &mddev->flags);
  8173			clear_bit(MD_HAS_MULTIPLE_PPLS, &mddev->flags);
  8174		}
  8175	
  8176		if (mddev->private == NULL)
  8177			conf = setup_conf(mddev);
  8178		else
  8179			conf = mddev->private;
  8180	
  8181		if (IS_ERR(conf))
  8182			return PTR_ERR(conf);
  8183	
  8184		if (test_bit(MD_HAS_JOURNAL, &mddev->flags)) {
  8185			if (!journal_dev) {
  8186				pr_warn("md/raid:%s: journal disk is missing, force array readonly\n",
  8187					mdname(mddev));
  8188				mddev->ro = 1;
  8189				set_disk_ro(mddev->gendisk, 1);
  8190			} else if (mddev->resync_offset == MaxSector)
  8191				set_bit(MD_JOURNAL_CLEAN, &mddev->flags);
  8192		}
  8193	
  8194		conf->min_offset_diff = min_offset_diff;
  8195		rcu_assign_pointer(mddev->thread, conf->thread);
  8196		rcu_assign_pointer(conf->thread, NULL);
  8197		mddev->private = conf;
  8198	
  8199		for (i = 0; i < conf->raid_disks && conf->previous_raid_disks;
  8200		     i++) {
  8201			rdev = conf->disks[i].rdev;
  8202			if (!rdev)
  8203				continue;
  8204			if (conf->disks[i].replacement &&
  8205			    conf->reshape_progress != MaxSector) {
  8206				/* replacements and reshape simply do not mix. */
  8207				pr_warn("md: cannot handle concurrent replacement and reshape.\n");
  8208				goto abort;
  8209			}
  8210			if (test_bit(In_sync, &rdev->flags))
  8211				continue;
  8212			/* This disc is not fully in-sync.  However if it
  8213			 * just stored parity (beyond the recovery_offset),
  8214			 * when we don't need to be concerned about the
  8215			 * array being dirty.
  8216			 * When reshape goes 'backwards', we never have
  8217			 * partially completed devices, so we only need
  8218			 * to worry about reshape going forwards.
  8219			 */
  8220			/* Hack because v0.91 doesn't store recovery_offset properly. */
  8221			if (mddev->major_version == 0 &&
  8222			    mddev->minor_version > 90)
  8223				WRITE_ONCE(rdev->recovery_offset, reshape_offset);
  8224	
  8225			if (READ_ONCE(rdev->recovery_offset) < reshape_offset) {
  8226				/* We need to check old and new layout */
  8227				if (!only_parity(rdev->raid_disk,
  8228						 conf->algorithm,
  8229						 conf->raid_disks,
  8230						 conf->max_degraded))
  8231					continue;
  8232			}
  8233			if (!only_parity(rdev->raid_disk,
  8234					 conf->prev_algo,
  8235					 conf->previous_raid_disks,
  8236					 conf->max_degraded))
  8237				continue;
  8238			dirty_parity_disks++;
  8239		}
  8240	
  8241		/*
  8242		 * 0 for a fully functional array, 1 or 2 for a degraded array.
  8243		 */
  8244		mddev->degraded = raid5_calc_degraded(conf);
  8245	
  8246		if (has_failed(conf)) {
  8247			pr_crit("md/raid:%s: not enough operational devices (%d/%d failed)\n",
  8248				mdname(mddev), mddev->degraded, conf->raid_disks);
  8249			goto abort;
  8250		}
  8251	
  8252		/* device size must be a multiple of chunk size */
  8253		mddev->dev_sectors &= ~((sector_t)mddev->chunk_sectors - 1);
  8254		if (!mddev->dev_sectors) {
  8255			pr_warn("md/raid:%s: device size is smaller than one chunk\n",
  8256				mdname(mddev));
  8257			ret = -EINVAL;
  8258			goto abort;
  8259		}
  8260		mddev->resync_max_sectors = mddev->dev_sectors;
  8261	
  8262		if (mddev->degraded > dirty_parity_disks &&
  8263		    mddev->resync_offset != MaxSector) {
  8264			if (test_bit(MD_HAS_PPL, &mddev->flags))
  8265				pr_crit("md/raid:%s: starting dirty degraded array with PPL.\n",
  8266					mdname(mddev));
  8267			else if (mddev->ok_start_degraded)
  8268				pr_crit("md/raid:%s: starting dirty degraded array - data corruption possible.\n",
  8269					mdname(mddev));
  8270			else {
  8271				pr_crit("md/raid:%s: cannot start dirty degraded array.\n",
  8272					mdname(mddev));
  8273				goto abort;
  8274			}
  8275		}
  8276	
  8277		pr_info("md/raid:%s: raid level %d active with %d out of %d devices, algorithm %d\n",
  8278			mdname(mddev), conf->level,
  8279			mddev->raid_disks-mddev->degraded, mddev->raid_disks,
  8280			mddev->new_layout);
  8281	
  8282		print_raid5_conf(conf);
  8283	
  8284		if (conf->reshape_progress != MaxSector) {
  8285			conf->reshape_safe = conf->reshape_progress;
  8286			atomic_set(&conf->reshape_stripes, 0);
  8287			clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
  8288			clear_bit(MD_RECOVERY_CHECK, &mddev->recovery);
  8289			set_bit(MD_RECOVERY_RESHAPE, &mddev->recovery);
  8290			set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
  8291		}
  8292	
  8293		/* Ok, everything is just fine now */
  8294		if (mddev->to_remove == &raid5_attrs_group)
  8295			mddev->to_remove = NULL;
  8296		else if (mddev->kobj.sd &&
  8297		    sysfs_create_group(&mddev->kobj, &raid5_attrs_group))
  8298			pr_warn("raid5: failed to create sysfs attributes for %s\n",
  8299				mdname(mddev));
  8300		md_set_array_sectors(mddev, raid5_size(mddev, 0, 0));
  8301	
  8302		if (!mddev_is_dm(mddev)) {
  8303			ret = raid5_set_limits(mddev);
  8304			if (ret)
  8305				goto abort;
  8306		}
  8307	
  8308		ret = raid5_create_ctx_pool(conf);
  8309		if (ret)
  8310			goto abort;
  8311	
  8312		ret = log_init(conf, journal_dev, raid5_has_ppl(conf));
  8313		if (ret)
  8314			goto abort;
  8315	
> 8316		assign_bit(MD_FAST_DISCARD, &mddev->flags,
  8317			   !conf->log && !raid5_has_ppl(conf));
  8318	
  8319		return 0;
  8320	abort:
  8321		md_unregister_thread(mddev, &mddev->thread);
  8322		print_raid5_conf(conf);
  8323		free_conf(conf);
  8324		mddev->private = NULL;
  8325		pr_warn("md/raid:%s: failed to run raid set.\n", mdname(mddev));
  8326		return ret;
  8327	}
  8328	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
