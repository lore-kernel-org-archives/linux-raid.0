Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441442;
	b=1pvfmWMUIZxzqI2Vtz8ILXtz3RUFziy7eh9xK4A1UyLu0oY5koGHK15kLqGWYXrijqtc
	 lSbi8ZcxAGPM4gLp7QcKb73m/dFnIDlfe/XL2FJEAraihamC23voDcXpn6U66DaGYtx7G
	 gCUu6n/uMbCSWXKTv4zu545jNcLY8Q1MUV7XlhGml+OrhRMOah9uMZYUsgoc3zCCV+0qG
	 vHnvy559Sv8r6lO8So6dMRChcdIc7EEAkNdNL6h7z7qD9bx3dnP9CKtBJI5KGOI1m0Qp9
	 D4sLi1pKp0fLraoydAfu2tzqledHSQZj3/uOCA1ey7ZqPnQPzRP+Oe4r8RDyvHQ8MZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QFAV0eZn/M98MYVjBkcNhFeQpuVZlcZL7Bb8LUSJyD4=;
	b=AjTFbDONAd4PQxhV5tXv2yScqTpuz8SPk0O+Kor+6dFnwkosVjjbnGsUi9vXEeoWf4kq
	 LIgylmF8VHGYwLHENmlKENU4I4P5fwd5bYeh059rpsw5fNHUzW3G4d4RMX6CcGHllBA3L
	 ZDSryiolkRvCb+zsz7zjQOygP0XL9kWqvCixIj+v1zgpMRixAyF2Ga29iMHInMOXQw9Um
	 eXBAErPXKn3kMWggdBOdLADQLgX142Ql4x/8SPxHuUYy0/1a6FHQ/JLud5Z+gSPpMxpzy
	 GF4rACo0nu/cdb8lqN1F4oCQx5G6W9fdCV7nlRWjXxzCt50mTGCAA6Zjxqw80k8PfkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=taws0BDu;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A52606A324
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 17:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A52606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=taws0BDu
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-48ed0b68895so1531521fac.1
        for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 09:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797441440; x=1798046240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFAV0eZn/M98MYVjBkcNhFeQpuVZlcZL7Bb8LUSJyD4=;
        b=taws0BDuHsOfCqkv4VSbwFFN28a3GhDWwKShocC0L3ABSpzft566iJs32sOVUmxWAv
         Qd/nmQ6prI515lu7b8ZP2PsnmFgYFfzIFM/b8EHrKMZYri5GZF6B5OcWZr5/UPtRSrSy
         g6MrkOrz944ybQ60dT2OpBSdjMwq96fSqnI1s/aOfjP2fev02mCgV4pqOHg6NWR7tgtN
         z0rPTL/AQ7nD4WOP5fqUQrNhedueSNjol7VPuyWGrPJMd5MGZoKz3elHJf06SGmdxDxz
         Ta0QZh9rlqQPS2vY/SnKqU2VpRLBs9RIyca1Mny35GTvhked5D09OgKJ8mYfwUUt+3TM
         Axig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441440; x=1798046240;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFAV0eZn/M98MYVjBkcNhFeQpuVZlcZL7Bb8LUSJyD4=;
        b=SyeiHKQu64FPDppkV4OmxV/JsCb4zuInHws4nGC+7mIc7jo6gxTK1LMgGJ9mfl/LxI
         mQJfdd5UYe/hOC24KBhPUqa4Lf4yeiG9993KYGMEfGBG+sDukGwR5AjdEVX5abUnqHLY
         ZANI6n4dpaP0AnsR9uZBXIuQHyfKHn745QvXgGEjlPT3GELkwfBFZS9pvRE1xaFZF6zr
         mhGILXhR7PFpUr+7Dz8eXIOOPWV1pT/vY7KxWXk2sKxYHQMR+YyV/BLGZudoroDTj/dy
         HKzUfX399p1bAd0b5EcUtOyA3Cw0seJSEP0SyvrXMdDS9eZ9Bp4lGhWAtBlp0WAhNEDS
         IxXw==
X-Forwarded-Encrypted: i=1; AL+hErHwi6PaOJFm8HiP/BtsTN9gp/yUzOA9U9JFdaebaEyf0aTohjiq2M+JTnvXx01rZrwIwChYCPmT2wUb@vger.kernel.org
X-Gm-Message-State: AB4q+uHNyb7CMkRsNPM79soF5JSbny2aN7CRA8nAxH3VkBo08JgZcf2I
	GHLs636ptFdszp7LQAYvgnsZrTJZlADB2BbCZFQkYV1R1whdANcGaAI/2UDLYXNxgPc=
X-Gm-Gg: AZFdTZfPsk8xiibpzHrfxSgDAxAl+R15BLsE1QvW42wkHSIlhWzETIA2U8dsWiFh1c/
	E5VUc9yxL/sfP0Go21du3jgei2R8Jhay8ugRO25DMqbaL4TLuQI+2veyswp/FNpFNhjZ7ByuwBB
	PfrreR0TQywDoRQChx7Q891Xeq3AT8pJRD3oYeB2eYqURlxzLaC+34M7RfmpDfXsjy1JBoFwYGC
	78PNhQyo2febFJTul8QkmosGiuXgpGq56JGp+qf6GGDpJc65cD7BnCtgkvTiII0n0O7k0qGqLIK
	28sDfNREcWJYLemO04s0qeHnXfXLFqkJ55+3se1hIqOvC9Ghx2t8ilzo6+lDNN4LTcvxiuLq34H
	LfhiQOvADzmn1bgSEhMU0Xcc79DxjkYa4qjvBAyJ7K0KVRwbtF8KNM51m9JPdShgul8ti46gDKy
	AL4eOg2bN81+NYflWGdmOxVqjH1yz49lwnX3jnpFv+J7n9jDuKst9UtJzIa0qhXUIcqbTzhKNRP
	fIhWFJgtqRVy2kemC8lVqaf1PG4pw9x3t5iLG/XGDrraKksnrbjhYr/XTo3upG+cZhHnBmqnZPX
	xCoVmR12DGkbczSn27jQTbYHeU/dn1/it3wmQHCIu16ETDqCj1nxiPTGmYXIScjiq9MTwf+9kV+
	kLe3+nKqg1lcpzRCmGnY4Jyt6b5TBdCnAOGVFtjbEDirJNFdttzrTuuF51D3RHfwHceB/
X-Received: by 2002:a05:6820:338f:20b0:71b:c1a8:c8ba with SMTP id 006d021491bc7-71f6d37043fmr1966709eaf.80.1797441439938;
        Wed, 16 Dec 2026 09:17:19 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm5993704a34.4.2026.12.16.09.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Yu Kuai <yukuai@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>, linux-raid@vger.kernel.org, 
 linux-block@vger.kernel.org, Aibing Chen <chenaibing@cmss.chinamobile.com>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Chandradhar Kumar <chandradhar.2003@gmail.com>, 
 Chen Cheng <chencheng@fygo.io>, Chengyu Liu <lui2012qwq@gmail.com>, 
 Chris Down <chris@chrisdown.name>, Corey Hickey <bugfood-c@fatooh.org>, 
 Hristos Nenkov <nenkov2004@gmail.com>, 
 Jack Wang <jinpu.wang@cloud.ionos.com>, 
 Konstantin Nikiforov <helllamer@gmail.com>, 
 Kyuwon Cho <kyuwoncho18@gmail.com>, Li Youhong <liyouhong@kylinos.cn>, 
 Miroslav Cimerman <mc@raidlab.org>, 
 Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>, Ni Xiao <nixiao@fygo.io>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Sajal Gupta <sajal2005gupta@gmail.com>, 
 Sanan Hasanov <sanan.hasanov@ucf.edu>, Tal Zussman <tz2294@columbia.edu>, 
 Vasiliy Kovalev <kovalev@altlinux.org>, 
 Yingjie Wang <x-professor@outlook.com>, Zheng Shuhao <viennaoffh@gmail.com>, 
 Zhou Minqiang <zhouminqiang2@huawei.com>, 
 incharilla <incharilla@incharilla.site>, 
 Shao Mingyin <shao.mingyin@zte.com.cn>, zhanghao <zh_exit@163.com>
In-Reply-To: <20261216040809.1024309-1-yukuai@kernel.org>
References: <20261216040809.1024309-1-yukuai@kernel.org>
Subject: Re: [GIT PULL] md-7.5-20261216
Message-Id: <179744143771.335608.610499649214089700.b4-ty@b4>
Date: Wed, 16 Dec 2026 10:17:17 -0700
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 12:08:09 +0800, Yu Kuai wrote:
> Hi Jens,
> 
> Please consider pulling the following changes into your for-7.5/block
> branch.
> 
> This pull request contains:

Merged into for-7.5/block, thanks!

merge commit: 7f2a0fec2e4319af70d7a063791fbd1940d45afd

Best regards,
-- 
Jens Axboe



