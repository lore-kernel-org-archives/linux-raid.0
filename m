Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585718;
	b=f/mJCNF9QiT5NeBsnk4e9Sa85lfPwuIbTFgxkjbIWicRBD5tDlyrsOsbJ7V4cWRq797c
	 vGpIxrVk4RFWfQnXAa0GuTqwq0miWUu5xsBZk1hw4fhLgVyhaKgcscf5XP6WoUXpJi1pT
	 HnV8j481oyWMseIgRE6flzdlWz1AeIyw34Jhz4Jl3NAUxVGHc/TdUKR78THTsPfRkGEGV
	 /sj70s9grrSsgQLnlMPXBH3/3v745SAGsvC/2wWj8kxWW4WGWQCx/MMqvh+TFlhtot5WU
	 nbwZ+eTf7eCeSgTx/4Ct8ja5TTlV3adlEDy68CUBmCK24ON8MeT7fgprqpkW7TLs7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585718;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=z6KPLf9PAbUeUiAF0++TOeThiPgi1I24ZgAg8wC3JaQ=;
	b=wM74g768nZzaY6v8pQPozw3ab90dE2pFySJadTd9wEknlsPOR+96HZSUi7VeFLNI+De1
	 QzOdW0pvlECPaJ9mpX7OAWvov/32lQ+7W3H/2N8m6ZmnfX5av39WNOOHG4QbIvg61zhFg
	 +9B8Dej9Zn5FVe6bnjZak51FbAT8CN/H3HawYiH2fV2BSAvYxy6hzEKj7GYRlXQNgdn6/
	 IQ25MARfS/pkG1hQOsuRBhR++BuqZMFiPk5am99wwqMj+mg5NY2OZDDq+C3ddOsZUhAfL
	 pXxmugzmfEHtI5KDnRz4OhG2Ji3/e200wQASnMvwtIm+HcDUtGxJzfKcTAIJfLkgXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0mlyFjk;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5732C606A331;
	Fri, 18 Dec 2026 09:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5732C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0mlyFjk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797585718; x=1829121718;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z6KPLf9PAbUeUiAF0++TOeThiPgi1I24ZgAg8wC3JaQ=;
  b=i0mlyFjk8YIf5ht6CZ5He8xrWvAeP/eTuB5Y/wM/cXg5rRAE0UZ2aQGo
   qv4EZHVZTj8yF0O42ppm/ADnXMG+w2iiKtp9vkBFL220onu4dyrqACrzO
   VwAR78SUNc1MK2M8HjlFSrNT2J6bs0VRQNLJJj3Jcb16tor/eP6FqCHvy
   z9Z6mq0lRXxvCk3FGp69dwfb9Y1SYcXFs72jb438TMHYBQpZqZtTLmQPu
   DKHJ9rQgptQtSoxUYyBeErTSe3OJ4X+oKWufKHSoX3nLfxC3yCaRvKvGB
   BAYh2kJMU2s0a1r7G5Qy0YVZu0FYZa51aWTpn/4wAWTMoVr9ndO3FwpFy
   g==;
X-CSE-ConnectionGUID: AFU3WtZ8QA6biGYvhfT/Gw==
X-CSE-MsgGUID: 529jSnauTlWzug5YUAIh9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6756031"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6756031"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:21:57 -0800
X-CSE-ConnectionGUID: aDkrs9owSA2Rlxvh4vmgsg==
X-CSE-MsgGUID: GuxinkmKQT6a12zpURtqVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17876308"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 18 Dec 2026 01:21:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeU9w-000000004Wr-2zXb;
	Fri, 18 Dec 2026 09:21:52 +0000
Date: Fri, 18 Dec 2026 10:21:05 +0100
From: kernel test robot <lkp@intel.com>
To: Fengnan Chang <changfengnan@bytedance.com>, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, Jens Axboe <axboe@kernel.dk>
Cc: oe-kbuild-all@lists.linux.dev, Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-raid@vger.kernel.org, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] md: add polled clone and suspend deferral
 infrastructure
Message-ID: <20261218101207.BKR4VuY2-lkp@intel.com>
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
config: sparc-randconfig-r2309-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218101207.BKR4VuY2-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218101207.BKR4VuY2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218101207.BKR4VuY2-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/md/md.c:9716:25: sparse: sparse: cast from restricted blk_status_t
   drivers/md/md.c:9716:25: sparse: sparse: cast from restricted blk_status_t
   drivers/md/md.c:9716:25: sparse: sparse: cast to restricted blk_status_t
   drivers/md/md.c: note: in included file (through arch/sparc/include/asm/cmpxchg.h, arch/sparc/include/asm/atomic_64.h, arch/sparc/include/asm/atomic.h, ...):
>> arch/sparc/include/asm/cmpxchg_64.h:95:36: sparse: sparse: cast truncates bits from constant value (ffffffff becomes ffff)
>> arch/sparc/include/asm/cmpxchg_64.h:95:36: sparse: sparse: cast truncates bits from constant value (ffffffff becomes ffff)
>> arch/sparc/include/asm/cmpxchg_64.h:161:55: sparse: sparse: cast truncates bits from constant value (fffffffd becomes fd)
>> arch/sparc/include/asm/cmpxchg_64.h:161:55: sparse: sparse: cast truncates bits from constant value (fffffffe becomes fe)

vim +95 arch/sparc/include/asm/cmpxchg_64.h

79d39e2bab60d18 Babu Moger    2017-05-24   89  
ec7633de404e7ce Arnd Bergmann 2023-06-28   90  static __always_inline unsigned long
068550631fbe0b7 Andrzej Hajda 2023-01-18   91  __arch_xchg(unsigned long x, __volatile__ void * ptr, int size)
d550bbd40c0e10a David Howells 2012-03-28   92  {
d550bbd40c0e10a David Howells 2012-03-28   93  	switch (size) {
79d39e2bab60d18 Babu Moger    2017-05-24   94  	case 2:
79d39e2bab60d18 Babu Moger    2017-05-24  @95  		return xchg16(ptr, x);
d550bbd40c0e10a David Howells 2012-03-28   96  	case 4:
d550bbd40c0e10a David Howells 2012-03-28   97  		return xchg32(ptr, x);
d550bbd40c0e10a David Howells 2012-03-28   98  	case 8:
d550bbd40c0e10a David Howells 2012-03-28   99  		return xchg64(ptr, x);
d550bbd40c0e10a David Howells 2012-03-28  100  	}
d550bbd40c0e10a David Howells 2012-03-28  101  	__xchg_called_with_bad_pointer();
d550bbd40c0e10a David Howells 2012-03-28  102  	return x;
d550bbd40c0e10a David Howells 2012-03-28  103  }
d550bbd40c0e10a David Howells 2012-03-28  104  
d550bbd40c0e10a David Howells 2012-03-28  105  /*
d550bbd40c0e10a David Howells 2012-03-28  106   * Atomic compare and exchange.  Compare OLD with MEM, if identical,
d550bbd40c0e10a David Howells 2012-03-28  107   * store NEW in MEM.  Return the initial value in MEM.  Success is
d550bbd40c0e10a David Howells 2012-03-28  108   * indicated by comparing RETURN with OLD.
d550bbd40c0e10a David Howells 2012-03-28  109   */
d550bbd40c0e10a David Howells 2012-03-28  110  
d550bbd40c0e10a David Howells 2012-03-28  111  #include <asm-generic/cmpxchg-local.h>
d550bbd40c0e10a David Howells 2012-03-28  112  
d550bbd40c0e10a David Howells 2012-03-28  113  
d550bbd40c0e10a David Howells 2012-03-28  114  static inline unsigned long
d550bbd40c0e10a David Howells 2012-03-28  115  __cmpxchg_u64(volatile long *m, unsigned long old, unsigned long new)
d550bbd40c0e10a David Howells 2012-03-28  116  {
d550bbd40c0e10a David Howells 2012-03-28  117  	__asm__ __volatile__("casx [%2], %3, %0"
d550bbd40c0e10a David Howells 2012-03-28  118  			     : "=&r" (new)
d550bbd40c0e10a David Howells 2012-03-28  119  			     : "0" (new), "r" (m), "r" (old)
d550bbd40c0e10a David Howells 2012-03-28  120  			     : "memory");
d550bbd40c0e10a David Howells 2012-03-28  121  
d550bbd40c0e10a David Howells 2012-03-28  122  	return new;
d550bbd40c0e10a David Howells 2012-03-28  123  }
d550bbd40c0e10a David Howells 2012-03-28  124  
a12ee2349312d71 Babu Moger    2017-05-24  125  /*
a12ee2349312d71 Babu Moger    2017-05-24  126   * Use 4 byte cas instruction to achieve 1 byte cmpxchg. Main logic
a12ee2349312d71 Babu Moger    2017-05-24  127   * here is to get the bit shift of the byte we are interested in.
a12ee2349312d71 Babu Moger    2017-05-24  128   * The XOR is handy for reversing the bits for big-endian byte order
a12ee2349312d71 Babu Moger    2017-05-24  129   */
a12ee2349312d71 Babu Moger    2017-05-24  130  static inline unsigned long
a12ee2349312d71 Babu Moger    2017-05-24  131  __cmpxchg_u8(volatile unsigned char *m, unsigned char old, unsigned char new)
a12ee2349312d71 Babu Moger    2017-05-24  132  {
a12ee2349312d71 Babu Moger    2017-05-24  133  	unsigned long maddr = (unsigned long)m;
a12ee2349312d71 Babu Moger    2017-05-24  134  	int bit_shift = (((unsigned long)m & 3) ^ 3) << 3;
a12ee2349312d71 Babu Moger    2017-05-24  135  	unsigned int mask = 0xff << bit_shift;
a12ee2349312d71 Babu Moger    2017-05-24  136  	unsigned int *ptr = (unsigned int *) (maddr & ~3);
a12ee2349312d71 Babu Moger    2017-05-24  137  	unsigned int old32, new32, load;
a12ee2349312d71 Babu Moger    2017-05-24  138  	unsigned int load32 = *ptr;
a12ee2349312d71 Babu Moger    2017-05-24  139  
a12ee2349312d71 Babu Moger    2017-05-24  140  	do {
a12ee2349312d71 Babu Moger    2017-05-24  141  		new32 = (load32 & ~mask) | (new << bit_shift);
a12ee2349312d71 Babu Moger    2017-05-24  142  		old32 = (load32 & ~mask) | (old << bit_shift);
a12ee2349312d71 Babu Moger    2017-05-24  143  		load32 = __cmpxchg_u32(ptr, old32, new32);
a12ee2349312d71 Babu Moger    2017-05-24  144  		if (load32 == old32)
a12ee2349312d71 Babu Moger    2017-05-24  145  			return old;
a12ee2349312d71 Babu Moger    2017-05-24  146  		load = (load32 & mask) >> bit_shift;
a12ee2349312d71 Babu Moger    2017-05-24  147  	} while (load == old);
a12ee2349312d71 Babu Moger    2017-05-24  148  
a12ee2349312d71 Babu Moger    2017-05-24  149  	return load;
a12ee2349312d71 Babu Moger    2017-05-24  150  }
a12ee2349312d71 Babu Moger    2017-05-24  151  
d550bbd40c0e10a David Howells 2012-03-28  152  /* This function doesn't exist, so you'll get a linker error
d550bbd40c0e10a David Howells 2012-03-28  153     if something tries to do an invalid cmpxchg().  */
f05a68653e56ca2 Sam Ravnborg  2014-05-16  154  void __cmpxchg_called_with_bad_pointer(void);
d550bbd40c0e10a David Howells 2012-03-28  155  
d550bbd40c0e10a David Howells 2012-03-28  156  static inline unsigned long
d550bbd40c0e10a David Howells 2012-03-28  157  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new, int size)
d550bbd40c0e10a David Howells 2012-03-28  158  {
d550bbd40c0e10a David Howells 2012-03-28  159  	switch (size) {
a12ee2349312d71 Babu Moger    2017-05-24  160  		case 1:
a12ee2349312d71 Babu Moger    2017-05-24 @161  			return __cmpxchg_u8(ptr, old, new);
d550bbd40c0e10a David Howells 2012-03-28  162  		case 4:
d550bbd40c0e10a David Howells 2012-03-28  163  			return __cmpxchg_u32(ptr, old, new);
d550bbd40c0e10a David Howells 2012-03-28  164  		case 8:
d550bbd40c0e10a David Howells 2012-03-28  165  			return __cmpxchg_u64(ptr, old, new);
d550bbd40c0e10a David Howells 2012-03-28  166  	}
d550bbd40c0e10a David Howells 2012-03-28  167  	__cmpxchg_called_with_bad_pointer();
d550bbd40c0e10a David Howells 2012-03-28  168  	return old;
d550bbd40c0e10a David Howells 2012-03-28  169  }
d550bbd40c0e10a David Howells 2012-03-28  170  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
