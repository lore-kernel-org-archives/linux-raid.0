Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580026;
	b=Gm7P4jG9gziIM+DtWAu6DHiJjcG7/eUYhXGlyDQaxhTmUny/weiPgeUVSFlRdwgSJSnw
	 ile2IoUtCy2vJuAa28Z1gc1htXuGepda2JCgQbc1ypKvdnOkTK0oMWH7KFjkd9QiTUurO
	 M/2IUyAUXI7TPSyY0bDucpxoQ+H29HM3jb6Hgw3FtLIdGrdvCTUCrGPUQ3rdbqt5SSQ/F
	 rIP21+Gi3t0w7RzZ6jdZDCF5xLbfkuhSBZ57di1kWYdEnrmBFGvOiurU6PueyTIdE3+V6
	 wOYN/Ae8Avcg5wl3bmVrNvdGGgIVceTWLLuHlLISKDPle+OdhAafCCliZBIXEbdUjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580026;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QqSK60lpr868z5cmcf3Zj8sT0jK3QaGrpq+BVgtmU5I=;
	b=coNGckobcYmetmCCT6h7F9dEPdJ8uuoGvu+wotyOlviPzRnv7EDRrd+PvbGOjDsqRjTz
	 ShuvffRYU8/NWiUBYJ0orFj1kibLl4gBuuHr2UhYP9inBgc3MSW3WSbFqNX+7/7zZLm0u
	 pZxT+gEsv67chbdgH17UnjsXvazV00KJrrZNtgh3AUgJAYSSAdBhnMQrvrx+HUnD5B8XA
	 Nol4sojTCdmDQNVd9rCy+EX6m7w8DGuSMOZ8v8cJchYl2V+26j4vbPSIs1qYsyiJw645m
	 qB2TvBmY1K0WtQgVw6QFoMcvx2Z85hx03LiBEwhUm61zogf90f2jfu3FWLFwfsobH9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEzetS7b;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8C1606A334;
	Fri, 18 Dec 2026 07:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8C1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEzetS7b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797580027; x=1829116027;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JT4hgb8/2ra0lPQ+5Pf2FogK7GAgb+ksi+q7GwqhtuA=;
  b=PEzetS7bWMME33teuvOog8zayaEU7MwW1maRxlgk4xW5FY11mtPR72BL
   PjDIfTYr9HKlQ/9VcHC65Golk25iu/RCwjySCN5C7jAX50lIrt2b68vpO
   6+7hqCz6nSIUFKXNuUQYjAX96dmq30L803YvZigodSx2BphzkDtxcF3AE
   U/5o6n/sXe78kH8TyMHzp+kIYTBT6jKsZoWQ7g4m7P3obiP6+RAbmx4zv
   fJiZEdgf8UoBpmLTE9wkXyhgiO2PBjb6BKDWA+/JiSVuPqy3K3qArT+0K
   y3n/+XvnMH6PR1ZJPsAsBkpGKB97tgl9AEbirc6XW17OPeR8UH7FBpmmW
   Q==;
X-CSE-ConnectionGUID: FvZ/GlEfSmyPeSFPNUBFxA==
X-CSE-MsgGUID: T25DIk8rRvqnqdU13y0nzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1491303"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1491303"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:46:55 -0800
X-CSE-ConnectionGUID: EUpl3zY5RKeYtrVKDHeYwA==
X-CSE-MsgGUID: Jmio4eeNQteFvfMz9RzzBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19625420"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 17 Dec 2026 23:46:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeSfy-000000004Uj-0WSM;
	Fri, 18 Dec 2026 07:46:50 +0000
Date: Fri, 18 Dec 2026 08:46:23 +0100
From: kernel test robot <lkp@intel.com>
To: Fengnan Chang <changfengnan@bytedance.com>, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, Jens Axboe <axboe@kernel.dk>
Cc: oe-kbuild-all@lists.linux.dev, Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-raid@vger.kernel.org, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] md: add polled clone and suspend deferral
 infrastructure
Message-ID: <20261218083939.V4BMAFzH-lkp@intel.com>
References: <20261217065839.3994629-3-changfengnan@bytedance.com>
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
In-Reply-To: <20261217065839.3994629-3-changfengnan@bytedance.com>

Hi Fengnan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Fengnan-Chang/block-fall-back-to-IRQ-queue-when-poll-tag-allocation-would-sleep/20261217-065837
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261217065839.3994629-3-changfengnan%40bytedance.com
patch subject: [PATCH v2 2/3] md: add polled clone and suspend deferral infrastructure
config: s390-randconfig-r2302-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218083939.V4BMAFzH-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218083939.V4BMAFzH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218083939.V4BMAFzH-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/md/md.c:9716:25: sparse: sparse: cast from restricted blk_status_t
>> drivers/md/md.c:9716:25: sparse: sparse: cast to restricted blk_status_t

vim +9716 drivers/md/md.c

  9703	
  9704	static void md_end_polled_clone(struct bio *clone)
  9705	{
  9706		struct md_poll_io *io = container_of(clone, struct md_poll_io,
  9707						     bio_clone);
  9708		struct md_poll_io *head = io->poll_head;
  9709		struct bio *orig_bio = head->orig_bio;
  9710	
  9711		if (likely(!head->poll_next)) {
  9712			if (unlikely(clone->bi_status) && !orig_bio->bi_status)
  9713				orig_bio->bi_status = clone->bi_status;
  9714		} else {
  9715			if (unlikely(clone->bi_status))
> 9716				cmpxchg(&orig_bio->bi_status, 0, clone->bi_status);
  9717			WRITE_ONCE(io->poll_done, true);
  9718			if (!atomic_dec_and_test(&head->poll_remaining))
  9719				return;
  9720		}
  9721	
  9722		/* An active poller finishes the group after returning from bio_poll(). */
  9723		if (xchg(&orig_bio->bi_cookie, BLK_QC_T_NONE) == MD_POLL_READY)
  9724			md_finish_polled_group(head);
  9725	}
  9726	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
