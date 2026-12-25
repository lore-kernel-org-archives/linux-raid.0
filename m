Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229940;
	b=vr0oc/N7j0HYr8fzj+ayfcuKc0yXg4MBppVGjwAVjDkcG0fgqQm9Ac7LvkMpU0tikoFp
	 XAoSSBnPFX++bskpj8wgrmQhpJUkqVxq/ESHYhQJHtGPVrhSuj/6Wwwirs1cBy0GC2Fcv
	 PYMb3LAJYwUgmvEe18wf8RP4Q0ldlx3Ux0cBfczTBN483r1/1ggsGUWULrYRt9C9vNC3I
	 JkYU3YmgIY5Owms6NGJlc8IFY+ReYx3w44GwPvKm5mLrnjyofZHWniX1ZAm+KkV5CbPt0
	 0omI60lrT8m/+zLaeU4coxNL+kRaxMxvcLBl5njlmJeR6uxL2wbfRFnm52WiF42FB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eWHpMZEZT0dY5Ch/wBiQ+/pf8A/GLD5/2o+BXViHxIg=;
	b=qv+bDcTor563ipSW9yfI7Xo9lZz7jf4elmINd0/hxFC1ihbMn/tAuStVZBD+Q323dbli
	 LQu+9MT/SefVCViaGVL/rSwKVo1kliGh9Z2Ts4fGb9aHYlRSzQxwElxebRNx8AzBy4B6p
	 eCzJntw/LvMwQ0Y/Cpk+AFlahfU1YMt8XelNXNBJaYRHscz+eps9eKhxHs7iPRL1eZlu3
	 +0rm7ls5mSNWIqU2CbWt+90ic/HCbqn0C52bEamvA0kQEFewXiDojq10m8BFnWMKWJRHm
	 4gtwixhv2bU4AFlxmY+DkcQA8ummact6DilpQf4pgUfkZ2qAAiWLdcnxVboiYVyaKZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/ulJIgN";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC0E606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 20:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/ulJIgN
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7a6713434so3805305ad.1
        for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 12:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798229939; x=1798834739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eWHpMZEZT0dY5Ch/wBiQ+/pf8A/GLD5/2o+BXViHxIg=;
        b=P/ulJIgNGCrvY6Z7Ks17DOTBTdlOtfDFduJ81/yOhpvjb3CbVTJ2qHNz9vWls5Yji2
         o05aonpkf9Yzex8jksRwO9mU/OqNmH3zekAuNX94Lh/jiVYChEl286rPtUp1RtWp10KG
         UuPF+Sj6bgg8jQ4HK3rJ999NJniQwBwX14vx2QeK2AA+KqAY4HuNRlNHuUy2XEZTehrO
         nVBh5aleQ7UhPhD1MxURQAuPzVSph2Tc8/KwWtcMQ/qPTCOAmTAVal+7W7wnHC49ot7K
         K3ScHKHXr6FUbViZ0xmMmLjI6dNnSyzBPP8Tt7tmazZKNuPwyUHzwxlEpc9esvy+BZRn
         +kOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229939; x=1798834739;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWHpMZEZT0dY5Ch/wBiQ+/pf8A/GLD5/2o+BXViHxIg=;
        b=XirljhnbKu6CYnrrAt22yOgdFrqW4bxajiMSJbpvgt4biyuKxesBqpN6q1ykcReiFr
         CVZH6ZsgKg8qCeaL/1+CaTEjwNAYM/tuCr6IZb8VvAG71OMvcuOvGxp/B7H8nF3FOBiK
         rMZXzHN6tOzPCaqiMgeoLlOdWdPM9VWUOuDmUJp6idkggJ1FVrO/WxqdaeywvYoW4EnR
         IPNSGElmEPzAtHjYuPY5dTcI3g7Gm3USPqndHoIjqCXGbSaZo5M4++AsBXy8Q65imKN7
         l59Trqp8e2ReRhKStJTjwCO1nXXzw8Us/9/pTBdiAU0hi+sL43spgrQgeDkOv0Vks0+3
         Wz+g==
X-Forwarded-Encrypted: i=1; AL+hErHI9n0hPB+UoJXR5wNWDraTzuAxS26OTzDy9O6HLPZtSgs7wF2TjnNIV1lIuKsth5BIx7iINAyvo8Bh@vger.kernel.org
X-Gm-Message-State: AB4q+uGpogv7EblHpam5Iks2GyAEI4Q/JQhEh41W8/xXpFr9BU4LkPvP
	m4XMuK3QSRMk+tUUN62ifvw4cgz3FCh1rzT+F5k7Xp9GAuz/YFyFYYxU
X-Gm-Gg: AZFdTZdFx4DiRKaVOXn+7SxepLIaUzDSzg3405pGN5WaxqTF0PuVtEqc2lRAy8udEDd
	qx6JrqddrUH80Tg+4QJUsVmCJeB6mDaocUf2KQnDltSlzqsqS4USYNgl3+rRej4o+XWvodEkfrn
	SLgilV+mYFQ821MQeKMjyi9Sc5HhBwzkARgM4O8BChtNVHmpDxFHKCFB5+ROgyrc9Xe/0XCpYmP
	RM0SYT02S0a2hcXsBog+OKcQkN8khpZ7I7XYwYCgc3KxpqDHOUvK56N9+daYryt+YE/eYiiJbEX
	tRY/HkhAmFyTvS/wm6AtqLK5bFNrU3qTcBBaB7l6Uh/kFaC+uCxB/o1rqCUVMf4YO31TwyKAfDj
	oqyKhp213+yAhj8u/4jRX+DYb3vHk09e1laEmtfyfGfhRgUechzJwwGWzAv1GZU+TtXxHCi8OOk
	FyHZKz7xRRAtvF298UHrFmQO89OcnYBjWIaaxp8cRyPKEVGwcFnajHEF98yJ/tVgl24+o8CPe+E
	hUxRUmWbQHuLDrDX4ZA6gipiHpHhOSpQHc5RXph61p6MINQFvswkdoj/tDwBGAg464AOSXC/cs9
	ZXkkajIM3v+eKZ1Kwumsjso1h7fBvOhIXymQYGgA5Z9t82n/xi7OSOWh0rU+f0eHUN0uRhZexRj
	FqmNmfnicU7LmNaFXKcwg7gdKFza26FrQiejVxyT5zvGg5wnwdIyx5U9PKCGhNg==
X-Received: by 2002:a17:903:230f:b0:2f7:2cbc:7532 with SMTP id d9443c01a7336-2f7722e55ebmr160819185ad.2.1798229938929;
        Fri, 25 Dec 2026 12:18:58 -0800 (PST)
Received: from ?IPV6:2405:201:4039:40a4:ce85:a19:f69f:fb9e? ([2405:201:4039:40a4:ce85:a19:f69f:fb9e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm104866915ad.8.2026.12.25.12.18.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:18:58 -0800 (PST)
Message-ID: <ec29fc30-aa8e-47c8-a5e6-00e0b06127e4@gmail.com>
Date: Sat, 26 Dec 2026 01:48:54 +0530
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] md: fix out-of-bound by adding checks at store
To: yukuai@fygo.io, Song Liu <song@kernel.org>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 linux-raid@vger.kernel.org,
 syzbot+9e3014263a35700ab49b@syzkaller.appspotmail.com
References: <20260923124634.5497-1-aadityakansal390@gmail.com>
 <e743762c-2ed0-465b-bfa1-57e75aabf034@fygo.io>
Content-Language: en-US
From: Aaditya Kansal <aadityakansal390@gmail.com>
In-Reply-To: <e743762c-2ed0-465b-bfa1-57e75aabf034@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 10/22/26 9:03 AM, yu kuai wrote:
> Hi,
>
> 在 2026/9/23 20:46, Aaditya Kansal 写道:
>> syzbot reported array-index-out-of-bounds in super_90_sync()
>>       UBSAN: array-index-out-of-bounds in drivers/md/md.c:1697:17
>>       index 124 is out of range for type 'mdp_disk_t [27]'
>>       CPU: 1 UID: 0 PID: 10197 Comm: syz.3.1362 Tainted: G    L
>>       syzkaller #0 PREEMPT(full)
>>       Tainted: [L]=SOFTLOCKUP
>>       Hardware name: Google Google Compute Engine/Google Compute Engine,
>>       BIOS Google 08/05/2026
>>       Call Trace:
>>        <TASK>
>>        __dump_stack lib/dump_stack.c:94 [inline]
>>        dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
>>        ubsan_epilogue+0xa/0x30 lib/ubsan.c:233
>>        __ubsan_handle_out_of_bounds+0xcc/0xf0 lib/ubsan.c:455
>>        super_90_sync+0x1eed/0x1ff0 drivers/md/md.c:1697
>>    ...
>>
>> super_90_sync() exists for older version 0.90, which supports up to 27
>> maximum disks (MD_SB_DISKS). This function doesn't contain any bound checks
>> for raid disks. The repro wrote higher value (124) in raid_disks sysfs
>> attribute to trigger this bug.
>>
>> The repro is one configuration that triggers this bug, which is caused by
>> the lack of proper checks at sysfs stores. Store is one path to reach
>> OOB.
>>
>> Add helper function md_check_disks_fit_metadata() and call it at
>> raid_disks_store() and metadata_store() to reject the write for
>> mismatched configuration (raid_disks > MD_SB_DISKS for major == 0). This
>> prevents invalid configuration via stores from reaching the super_90_sync
>> function.
>>
>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>> Reported-by: syzbot+9e3014263a35700ab49b@syzkaller.appspotmail.com
>> Closes: https://syzkaller.appspot.com/bug?extid=9e3014263a35700ab49b
>> Signed-off-by: Aaditya Kansal <aadityakansal390@gmail.com>
>> ---
>> v2:
>> - moved the fix from super_90_sync() to a level above at store functions
>> - add checks at stores themselves to prevent wrong configuration from
>>     reaching the target function
>> - add helper function to be called at all the sites where check is
>>     required
>>
>>    drivers/md/md.c | 23 ++++++++++++++++++++++-
>>    1 file changed, 22 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/md/md.c b/drivers/md/md.c
>> index 680b34a63cb3..f0f693f6bf7c 100644
>> --- a/drivers/md/md.c
>> +++ b/drivers/md/md.c
>> @@ -1354,6 +1354,13 @@ int md_check_no_bitmap(struct mddev *mddev)
>>    }
>>    EXPORT_SYMBOL(md_check_no_bitmap);
>>
>> +static int md_check_disks_fit_metadata(int major, int raid_disks)
>> +{
>> +	if (major == 0 && raid_disks > MD_SB_DISKS)
> Just checking major == 0 is not enough, external metadata should be excluded,
> and all possible cases should be listed and checked, as I'm not sure if there are
> other cases for now.

|Hi Kuai, Apologies for the delay. Your review bounced from my gmail, so 
I didn't know about it until now. The current source seems to solve the 
issue, so I am dropping the patch. Thanks, Aaditya|

