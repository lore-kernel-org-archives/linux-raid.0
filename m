Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585058;
	b=PAefjJieWpaSetb98REDBaXDZwsqJWc3Ar3nKMfl49Ft6lhhScntxTfR++xo0Dap5nyl
	 AzTxbwkTHPXOrwJZAhlsygbcv/PQamkda8Z8XJBSX9/qSlIDtwE6XndnKZm1GsCvE8ANZ
	 g30j14UkW/E5ipZBVFftRhWyKrxiLJmCmtcjdEUgaZLklVjEM44FT4Y1aVLmVFUo6skrJ
	 5wuRIqLHxYuoA9PHA+lLxcrfsd2kX3xtSGJzUk3xkyhaFmV8xWRI+qziNl2940hBjsZLW
	 o1LvHCkOmBd43rLYN9fHowRWISchlLiPmjgErfK3WoD4iq1ceidUmsT6ctahZ/YnzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585058;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BN557Xd1oU9FoEV7HoZ2NMcNkdUeLK4jWY3UnpEPDb4=;
	b=Ap943v6Wpga5hNu5hSZZWaOmbWaFVLbOwttnwaAZkbLbB6KpBEqPfUK6CAFDnYC/fDxj
	 JWU4X4ikA+hhxQQUEbNA2v8STHmuTZkOloKSIMIWmJ1oSV6AwOczLjh8+x8NYFNHrZsbe
	 MUkLG5UQx6iGE0Oj2EaLKPw92zQ4SsqFvyQ2qIxYVPcb0mZGUVyqkhx0niZdrI8hJ8bhm
	 92vJPhvHbOZqraUtwLANF4f7LXHPtCZPjqtCNftq2hWWetGTvHWlgkztwRCLnpwjKEYQ2
	 sVbNmFbihimaEQVQcOcQuxfPG+Uo5c684QV6NuN0Cu9mOeAPUO5cRdIv59VyaglhMjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaEbMAm1;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E1A606A32D;
	Fri, 18 Dec 2026 09:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaEbMAm1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797585058; x=1829121058;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BN557Xd1oU9FoEV7HoZ2NMcNkdUeLK4jWY3UnpEPDb4=;
  b=XaEbMAm1QOaZjgLogZVtICq5RXjUqm9YN/pEdSLqVPiTgM4B7kbs/BS3
   UJW8y3qIQoSkVSwtarNJ+sj7qYUbo33uU8MhXbHVH5Q7CxDqJ73g0WJ3J
   Glv/gSpbq0wTdFYQvrinkoBwDTWSfAKIhPImfZcVGBxQBkke5bO1Qj2ms
   4yh8OTNL0/Tx1Dm9stjh/HwNQYrbY64/dvxwkmAdyYhoOzULnmIPB6OEl
   Y3kLp/R4l0mvUamMa23OSD9bTe7eDZdIbBTm5OrZ4sJXAyVYjIc/+lh32
   55B/JkdwRhvr9LCj48Wlst4VkJF2DO2ezOAU2caWy01i/25Jo6UYfoTg2
   A==;
X-CSE-ConnectionGUID: bEa/y4unQQyZ5UIpbr9Uxw==
X-CSE-MsgGUID: 9TkX0KCpTpers8tdv83GLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6806926"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6806926"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:10:57 -0800
X-CSE-ConnectionGUID: KGgg6q44Q9CyGITqown6Lw==
X-CSE-MsgGUID: rq7OzS0STMWSf/A09zInOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18035850"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 18 Dec 2026 01:10:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeTzI-000000004Wf-2Oae;
	Fri, 18 Dec 2026 09:10:52 +0000
Date: Fri, 18 Dec 2026 10:10:17 +0100
From: kernel test robot <lkp@intel.com>
To: Fengnan Chang <changfengnan@bytedance.com>, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, Jens Axboe <axboe@kernel.dk>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
	Christoph Hellwig <hch@lst.de>, linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] md: add polled clone and suspend deferral
 infrastructure
Message-ID: <20261218100328.pSQwsgTq-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Fengnan-Chang/block-fall-back-to-IRQ-queue-when-poll-tag-allocation-would-sleep/20261217-065837
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261217065839.3994629-3-changfengnan%40bytedance.com
patch subject: [PATCH v2 2/3] md: add polled clone and suspend deferral infrastructure
config: sparc64-defconfig (https://download.01.org/0day-ci/archive/20261218/20261218100328.pSQwsgTq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project e9ba9d2a90c9f7f4776575ed40d099c80fc7fed3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218100328.pSQwsgTq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218100328.pSQwsgTq-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/md/md-mod.ko: symbol '__cmpxchg_called_with_bad_pointer' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
