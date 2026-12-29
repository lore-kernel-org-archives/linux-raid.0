Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585428;
	b=eHx+659bvbO1zT8mcHDuNZgXekWAQ8Wl0ic0cMUglYigeo+IIzIB2L1f1QKYU6Z9VOnk
	 FpRw3p2mHBIRK08fZXWc2ni47eEbcYJqe3JD989mKG+fUYowLO4RglRrm8Lw57ZEd3RT8
	 e9aZBpT2F5WhJioSX2WdknJDzgn3QqMba3o2jUl+qD101up5WJYcXQz4omfdlERaodm0/
	 yXs8vMS+xu3r3zKm31trrbKBlM64V5qK0WD5c9KGU6xr01KepLx0NDaQFY8Hqg70HcKQG
	 IhDrd8rTBXiNUZcoMdljT0v5RkP0YggAseZgQdCIxT+6Q2dIDvi+3X0HYKjDgprLiSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585428;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=dNio25qCpFx2IcStDHJHKIiURyusfGn/ARwZfHTPm4k=;
	b=NoPZzSgy/60NkXnRc1o3oAXEQQHCMpxIEo5cv/lKQZOZGXWskrXSof3hT4c7mLAyIQ3y
	 v4LTkpFUab6ierkz5gTm0b0xWvPcZFhKh195GuJK7YXu/qyyPpqyqH7uU4ymbpeP+SzAO
	 jpQ5t6gKUVP9xr+6unMZFgA66WlASerKjg3kmfNvwvwDl/wF4ilZRT1Bs40/0J5QDP+Au
	 XEsnNH126WG2pZ6YDTb43haZp8MQKAWF29pF7H556pG1otv0wA/T6FGHXAF9pHTyKJi9N
	 G1zx6GOUYB5Ms2ILZlg1Y8O4dDJXq3maxvzAR7SSPkFZptscgsCgQn/yocBJE4y1BNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GP9ohRcX;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEF9C606A31F;
	Tue, 29 Dec 2026 23:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GP9ohRcX
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 7EB5DC9313; Wed, 30 Dec 2026 08:03:45 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798585425;
	bh=mkkwWr3VMsrvoIYdmqC55cYJs3CR0zn+LG7Wtsq/NLQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=GP9ohRcX2Sw/Ruk7m8YINXH4RBx/PavPbZ3jcIk1uP6uVQMpuZStay/89V6o5Eimz
	 RkEftr5MO+67h6zGABkl91TpoQmC9ZypB8P/bhRRNkU8+pSp5Y8z11jEMbb5mLvSbk
	 pRnnpAfPvh+UJ3nHJ4XwtjHjxHTWnTH81DUIMQQ2EESW+Tdi1U1+P8h3c3hjSL9F3w
	 fESWQjdpM9xvHu9vXctw0IwfUBM1MH47wIUrBo7uNh3virXJDt+yb6xf3LoqaE9F4Y
	 xvPiNQdIu+p5W7r8+9DJZWuNo2+SeMRtPkPDDdoAG8kI0xmeReFfBmBXMMHtUdkdF6
	 hVNsME9MHoqow==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, NeilBrown <neil@brown.name>, Shaohua Li <shli@kernel.org>, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH v2 0/3] md: keep a recovering member's old data out of a resync
Message-ID: <20261229-md-re-old-data-1@snowrabbit.org>
In-Reply-To: <20261213233835.1407453-1-mc@raidlab.org>
References: <20261213233835.1407453-1-mc@raidlab.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 30 Dec 2026 08:03:45 +0900 (JST)

Hi Miroslav,

I ran into the bug of 2/3 as well, and tested your three patches on top
of mainline, ec4bfec84a86, in qemu.

One member was replaced by a new one, and I copied all members during the
recovery, while the array was written to.  The array was then assembled
from the copies, as after a power failure.  After the resync and the
recovery I compared it with what had been written.  These are the wrong
blocks of 4 KiB.  Each case ran twice, with the same count both times:

  near=2, 4 members, first one new     4976 of 16384
  near=2, 4 members, third one new     4972 of 16384
  far=2, 4 members, first one new       896 of 16384
  offset=2, 4 members, first one new   2490 of 16384
  near=2, 3 members, first one new     2484 of 12288
  near=3, 3 members, first one new     4955 of 8192

mismatch_cnt was 0 in all of them.  With your patches there was no wrong
block in any of them, also with an internal and a lockless bitmap for
near=2.  6.18.71 and 6.12.123 without the patches gave the same counts
as mainline, and 6.6.166 gave none.

I saw one more thing with near=2 over 4 members, where all members were
set to failfast and the new one had 256 KiB that could not be read
(dm-dust) in the part that was not recovered yet.  The resync then fails
the new member, with and without your patches, although it only needs to
be written there.  With your patches the data was right, so this is only
about the member, and it could be left for later.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>

Thanks,
Showta
