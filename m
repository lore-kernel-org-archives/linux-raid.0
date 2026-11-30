Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048002;
	b=Y3/0tghF32XV0puHlD6Om3e+yhQ9mf/JubRKcZc3O9G62yLl3EulgBzKReMgPI4BZvIZ
	 MztHtUCBl0AuNIiL3iGDo6+6VHc2p2KoaDcFWb9dgvrDcKRpM6SDpOt7KOnNPnuPEPEtM
	 nk0oC+HX/zH7Y0OSLsNO3WzHeS1pSgA0eT/7RHy+1GtSlQB6l5nEH0d5rp8uSWcf4xss+
	 lf5QAzS8nt2rcu2EYWvw7+O/SBDpcqA89WEcNwRM/VQDx8iDo+u7E9wjj3G52xzSIOUOX
	 GeymUorqVPGuqwC96JUoWZUfNYmg2UNKR1YZ5+GcwNjLDHgGp9bIXxbleguZnm3N6vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048002;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KwaFNkv4zfkNZ0ikMLoKdnxEpGH7Ia3s26MIsR5QRVc=;
	b=EjTB9Y3PLNN27SCRRQLAaxd2Y5k5CCuWmVCP0AZPWlYXhpVMe34BwumMqbjHk2RIKgaV
	 8TmRV1YUnGLorZx6RHLbl+bNOO6LzYUQDEDY73EzXMd4Mek+30/AHeJLRGeNcEq9oABP6
	 mQdtb2kQ6pMMciIgBJQCLdDsE+Kfl6Ow8jkEYt5KNg8jmHWgowv+jvjF1XEWe+JthPusI
	 WhTe/IiAZz8INwyVNzLH7hLoY9kFQ1S5E8qdbjTD8rHqeLGRs/y0hbPmJuTWntwDT736I
	 Ghc08kQeIq5qjKsZE73Huv39HLdTIagn6COjoDYyBjCHzutPh1cDL3ARfQLAeO+Ab+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEF1606A31C;
	Mon, 30 Nov 2026 14:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CEF1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jdQwG20c2z1c0YX;
	Mon, 30 Nov 2026 22:13:02 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 7C9AD40574;
	Mon, 30 Nov 2026 22:13:16 +0800 (CST)
Received: from [10.174.178.164] (unknown [10.174.178.164])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAnZPN6hA1rFYmlGQ--.58007S3;
	Mon, 30 Nov 2026 22:13:16 +0800 (CST)
Message-ID: <457b3f3a-f4c3-48ba-a3b9-fdc560883684@huaweicloud.com>
Date: Mon, 30 Nov 2026 22:13:13 +0800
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
Subject: Re: [PATCH] md/raid0: don't BUG() on a bio that lands off the end of
 the array
To: Palla Raghunath <raghunathpalla.0209@gmail.com>, yukuai@fygo.io,
 linux-kernel@vger.kernel.org
Cc: shuah@kernel.org, me@brighamcampbell.com,
 linux-kernel-mentees@lists.linux.dev,
 syzbot+422b372cabfbaa528725@syzkaller.appspotmail.com, song@kernel.org,
 magiclinan@didiglobal.com, xiao@kernel.org, neil@brown.name,
 Maciej.Trela@intel.com, linux-raid@vger.kernel.org, chengzhihao1@huawei.com,
 yangerkun@huawei.com
References: <20260923161729.122240-1-raghunathpalla.0209@gmail.com>
 <7f55f471-867b-47a9-8f02-f65adaf6cd29@fygo.io>
 <b7fd32d5-ae6f-4eb4-b02f-ba27db86ab5d@huaweicloud.com>
 <20261130140553.8067-1-raghunathpalla.0209@gmail.com>
From: Zizhi Wo <wozizhi@huaweicloud.com>
In-Reply-To: <20261130140553.8067-1-raghunathpalla.0209@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:gCh0CgAnZPN6hA1rFYmlGQ--.58007S3
X-Coremail-Antispam: 1UD129KBjvdXoW7GFyfKFW3Kry8urykWw45ZFb_yoWkGrb_uF
	Z09a4kJan8Jr47tFsrKF4avFWvga1agry7JFyUXwsFk34rXF4rXr4jg39avryrWw4IyrnF
	vrsrZa13Crs3ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbxxYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUF1
	v3UUUUU
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/



在 2026/11/30 22:05, Palla Raghunath 写道:
> On 14/10/2026 07:31, Zizhi Wo wrote:
>> We've recently hit the same takeover issue on our side, so this is
>> definitely a real problem that still needs fixing.
>>
>> I noticed the thread has been quiet for a while. If you haven't had the
>> bandwidth to follow up, I'd be happy to pick this up and send a patch
>> along the lines Yu Kuai suggested.
>>
>> Please let me know if that works for you, or if someone is already
>> working on it so we don't duplicate effort.
> 
> Hi Zizhi,
> 
> Sorry for the slow reply. I haven't had time to do the level_store()
> rework, so please go ahead and take it. Feel free to Cc me and I'll
> test it against the syzbot reproducer if that helps.
> 
> Thanks,
> Palla

Hi Palla,

No worries at all, and thanks for letting me know :)

I've been a bit swamped with work lately as well, so I may not get to it
immediately, but it's on my pending list and I'll carve out time for it
as soon as I can. I'll definitely Cc you when I send the patches —
really appreciate the offer to test against the syzbot reproducer, that
will be very helpful.

Thanks,
Zizhi Wo


