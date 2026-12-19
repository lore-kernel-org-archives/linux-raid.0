Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658646;
	b=lJGPk/jvkQaf99kNdY71cWXlXQkklAOyNc7d0OP5Nlte8SoIvRuBZBBmlLuM1KddKNwl
	 qp0cXnF7MlSY2i/AfFYKfVpEsZ9ja18mOvuEu1T5vkbMV3NbHaByE4ag/UqCLe9g2iSuW
	 ZK0sut03SrN2z2psV9VYF9mGSz0uJkEcJggKHk7K6O3XJ9YpF5YXeTaoo0xBKNxJ2ey0x
	 qbXSL/xhgtMj16OibhhK62aHdJK+mPclS80XUKIVb9AcTpK8eu1X8AwvGSO4j2iLy3hlS
	 IyuAJT1DCbSz/nsPQqLWHd6GgWfKGYm1xcr4h3+jZdRc6QJlFydOqR1Xw/QCIHQITeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
	b=0hkQG1FBDtSrCpNAsfeXcx4GN4Row3QInOogVL6ttQlhgT1AVRtdU13zBit9eLwsdaEf
	 hubU9FidulFWv7G1pNuTA+aRXBmHHYMUrISiGvc4GNfhqKdKujaQJA3utsuicm0YBW21P
	 50VSSF9mVTNTBc3lUrJyPBXmZ9r4tRF5yDJ734uiLTeOtGHIDDOSHNBl1BAHfrPps6sQB
	 91D3/BgQA50Ib2o+poL4bs/JSRUSbEjcGvgVEnLoBvs7URDCxRuyy6ecYIchuVo9H7GzS
	 qcnPG7I/+JIIkj+eII5cj2qUlcEiheDvtk+VzxQL9dXUK2G89D+GTdjaac3Q49DLYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpKadHh4;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8495D606A32F
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 05:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8495D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpKadHh4
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f597328fe3so334555ad.2
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 21:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658646; x=1798263446; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
        b=GpKadHh4RU2eAwI4lPQPEixlelMM/lZjbgPdZH0rGF+BbHrAl7/eWDnBxZZ/dvryeC
         bTY5ZoJt7rbZi+StoQXHp1G/lTyMgc6f3/fashFopBHJgT/wTsdEGmXi7oD0WdyIog7v
         QwQeXWSA3ZP+r8Nja13ZBs1+ihxowrTc2UihXzX+fpKNq9xbz87wGsudkenHBiPM4Ofw
         JF3xDkH4/t0XtpUxCjmQilBVfGJ4bO17md51hjwKXulgpFBzx3Yn5nS/T7blCBv7YD+F
         LmLgA6NCZ/wv2mM7L0XJBN9FxMFKKNOvPjHGaq4VunA1+Iixg8r9/ezk7Y00SLCB48EK
         yxpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658646; x=1798263446;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
        b=DDKU057LzQ0TAfZs/8Jg+SRavv8fPvvYluzdJEzDpMvOFV0Y/zuGlr0hMpw/ceIYzw
         6mqHXHjrssuPNNZA0KxOJJA0hnS7vjLb0E4TYfCwvcGG17gRYw2a+eAyCIHArR6QcR76
         fo2qwIZ8QAJjwZXiR06ZS6Ut8a2Mjads88HpjbKUdb9uliIaOIRVb5Z+tYfuh8/5Oj7N
         hCINf+d4RBcRCrJIOdIRS6S1G7awXjgXo/n3xazRr1G8INNt/fVGm3lW1pmbVlW0tlCO
         FZInMTaiYYok47w5M119Vwe1b5Ts5guAU8T7NJ5kSVFCcJ9JZjyGLLsU3DNuhLje2gDn
         uzRg==
X-Gm-Message-State: AB4q+uHEeMC92+ejTVxdhzxEx/Fxf4we0A4vDFgx69SyewbxzlGhzRLR
	woHADodJtBlim4ahFVdI+BTWaLwBXhc/Z6/BS8aHMEruO0JQ2xw5LcDuGoo34Q==
X-Gm-Gg: AZFdTZcj4MTa+rv1i5qTYJPgPV6bc7YCHr8Avtw9Ki/Y+HR3EkRp2COUWpiY/ovJHHf
	fm7utae0cLbHheOjb/sFIs+MFeOtnxGkp2g7HrAQ8RV3Ll0y/TRfCupF4b0T/yXkvW86VhegC4j
	vZfs6aWWyQEyvpYySVLY294v9qz5GCTh+FACJYstpr0ifvCWoYu1RbHWqKyl9UMdnqTpu/aLcqT
	qVfqDnH2P4XjF4w6QJGGypbPMb2aIrEwL48dPDjC8fVxIb/GOU+Krf4+Tt8er/STZzbkZa7HW2W
	Kt4wOS1QrRObHOuJqXGW5KAO9sFN8TA0ojVv+9U+uz5e6RkIoeqw6JNuc9ZBKdloNwxJn0o2qkQ
	torP73G+bFIf06PPWpkPaDVUDiyv7tmksi1xJpdK5HmHJNMj7AUCMSPMksyy0Nc/uq/AfZtYJWV
	dQ71ouaJOZsgwmuI22/2wm1w4HGuLKj29pULBVLp1bWHKrA6NAfOFVth3rRJfKScg6mKpLb8o+X
	f6GSJAi6znQFt7BZplu96i57G4QVXT/agWUWywBrgLA3paVqFH2cdCIntOTNmFIG51E18nbazNj
	hR8JRXd4TPUWl+1MramweiCD64Wdv/TXELIhefcvR8x8Tu0+Hn+QpH1/aPw8cDJ4MG7MBNQ9Xed
	YIvMGl1TnEP6JiZ9t7lrydKmyASqdFrAXIxzrNST2s/iZ8neZM+9ZupjE4ubz70dSUhyDVsODzv
	lfOb0VmXTbfElEozJT0MqrgsCg3iH31ZU5ozGFGErZxrcsOCZVq95Jz5N8o4E/rTmjuZY1p2b8v
	D3LiJ18w74Qm3MYrrY2zvCXIrM=
X-Received: by 2002:a17:90b:2d8c:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3b9b34b7b8emr664019a91.8.1797658645797;
        Fri, 18 Dec 2026 21:37:25 -0800 (PST)
Received: from runnervmee2he.qzv01sjacc3elonxrioma30qsc.xx.internal.cloudapp.net ([20.80.173.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm1290501a91.0.2026.12.18.21.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:37:25 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: subscribe digest
Date: Sat, 19 Dec 2026 05:37:25 +0000
Message-ID: <20261219053705.4002-1-ylh440104@gmail.com>
To: netdev+subscribe-digest@vger.kernel.org
Cc: linux-raid@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

subscribe
