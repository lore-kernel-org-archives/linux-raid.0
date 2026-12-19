Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658913;
	b=zcy3vdBNK88i20vDt2/wOMiiOTblBuicQJcyK9LAbyUYppbqMkiZcQgiavnHD93fjBaL
	 0fo3ywrAIwEwGaaReUVso1gT+HMRJYWHybVMQf00kLxAqPWkQ6efuTKbnpWk5+8+TCacE
	 lRZ7jxjCGjkFDeCAbI0qKJ0xGC0veyUfnq/y0bw/XQCOjH2igA1ahOXz8mrhEok6A79Zn
	 wGKmnMMgaoVsLFHNO2R1p6851qQ+PPgWakw53WCckqToIFz8xblKOpFet4vcMndXj5ceS
	 gZwsTxrNksvCWuAeR7Wx1XqXPd2LEzLnyY2pQQpCAw7OoN1QpWnJFAzyPLvNUNAJgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
	b=31ei4mDs9TuH6mlxkNXSL2uI7lPocymr3gF8y1Cut050/bK1jXAzSjwhkC7hx/b8/hpv
	 P/SkkVJqib1isLmDWIQqtBLChlGdht7z+Bv9RpL5aAOIydHV5H4eRyxkVMjl9s1PWZY3a
	 Hl+tcrYFzmgMKOSqBoTe5eKLc64PoTd5fCxepurVDjAOOXFG0BsbVpIlAtyP5B9cvIjVt
	 EUDV8kFXT6G4ny0hSlIPUeqEVxvYNB7cLHtrCDJRRRRC5C5GCOaGnwMXVD8+egnj7Rmju
	 3ZP53SWM/7KCnOS+WsmS4V34XBNcMOJMRZ2JZ33Kw5q7gAmvcrofZek3wvr00HLaepg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMAQN+jp;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F061F606A32D
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 05:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F061F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMAQN+jp
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5cd9b3131so342796c88.1
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 21:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658912; x=1798263712; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
        b=HMAQN+jphUB2Nh1z+6ABefUsAjee5i7Qs0l0lcq7GwYk2YHQSGgkkCtv1dPxCQGXlt
         ZUXloYnNG248mG8RrxS7SZRO4+BFFr7mO9ElsgZCGi2nDj2P31DmAmDMAVth53WBi+Ab
         pueykyw7OcLFIvV2jkOn3trYVXFxBPqAOME9mt6kDLpO+LycohD312/RBTJCrcodQ5tN
         YQJW1RnLMZCtbR6a5ibLB3ElvexV6yCigT6j7aFQLcwcEs74iu08Fh4ngSb+9WEkLrAV
         suOvNNU+2kQBIIw1C1BjvdBgsx790pOQzdTfKQr/FfwwG1OuKczCXJSrKZyeGUA8gVi7
         0gPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658912; x=1798263712;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
        b=aTyjT93tqeg0bg7tLSWvmdsKZg+Q4O73AFZzDSSZP57t6m0s3NOPITor3J33gWYwDp
         A/pTpKdUAhXoe4y9HU5q+1dljY3ltOCH1qvTg4XFlx5FEtwDDTmevj1mRV7qeNrKZtZF
         i/7d4z5Da1WdCAQg5KxuxqQiesOHvIgHGKc62M5i+5pQfy1aGUPdpVWiaPY0GgOTkwWt
         hqX0CHZMsn7Va51/+GLzcJxqNPBwPgK1+fQp2/5WoIiiZpCQzUPKCRvJPlwNlLcPxILC
         n3XgArRaLh3KP7eEczpE2xqVNg8c78N6CIKLMahTfXdA0M9OM9Th9OH17Fus+p8Ls+Gz
         Km7Q==
X-Gm-Message-State: AB4q+uHbzk5e/5oUB6SijxcoPG9z4j08Lg1jW9u8URIWbBwsfbdg5RtB
	R7FJ74p8HWe2SedCMS1kvynuDNmmQ94aDsEP9cMJlE9NuwyvIGaZpnN7
X-Gm-Gg: AZFdTZdktzYBAvgikjwqHyKou8Z2T+Wzx9lUzBgCengEhhi+rVyr+qYt6J/azTKbrf2
	8LUIqipnD8dnRGXTQxkFSGMzSv5Ik290HVJpHq5CPBWCVWsGgVbzQ+N2L4IFC3JURe0ZkWpH2BZ
	YrIfSZlq2aW/q5fmkM2WXiBshaIy0LZUV/dhpZp1zQLFGG7cDpMzHrWfXBTixV7BEwQQvsZKozA
	jXE6VxhHUHxoSAOsQUQ9wgLDWX8b6Vez2h+dypdVEcZNPmpSeEW/dL7IqIllk0bzZTwWd2SP5n6
	g4gzjKxHb1Zqv1xe4yDRlw7DExX11nmTc4tjVJZMS9LNOFs5cL/qgX3jgYohPwUEcyGngiRQTzA
	k96XYD0/sP/FU0aC7qyh5UGy99qBwjrp1D/M/zkBFjtiubQQEyW0bCX/2nyxNax2nChLOlzl1rU
	NxpHVH6n4RECBFbNx5c41YjOlraPdPFvCl8aJOg1AhgYNak2SpBZ0j6iXGSK0LQgYCY4HeNj+Rm
	BSmwbmmcLve/bDT6p7sVmZGiM+Uj5lCc7Pg/M0TedfsERrWsRdkbbsmF1X//0IEBKo1JRGF+NMs
	SaF+63039LwmtgEup2ihil9cUAORsaGmjxorsbuj1qMH+5WdKmDJTiEiLYyyhfQAdhsNSADgUDh
	/OvIZKlSDQzcVrSkHBYTF/mAnc98LY2llfyLy25hOTDEVFhvQ/yjKYilxA3c98qqTE5njW3mYM2
	CHzlfgtKAe8WBBZGy/u55C0kwIt03ixKTUsd/0t7HYgXmkPw31tloRn1nXhNZ4Vx4VQ/QpFBXO3
	5PFw8vXfDUG7vhssVEEIHHyEyXWu/czRKnN0RBeVWJAJJSkVks=
X-Received: by 2002:a05:7301:150e:b0:389:b901:c5c3 with SMTP id 5a478bee46e88-38a922053f4mr2251021eec.7.1797658912009;
        Fri, 18 Dec 2026 21:41:52 -0800 (PST)
Received: from runnervmee2he.byf3a4vxggvejhqgqdn4i5q5zg.dx.internal.cloudapp.net ([20.168.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm3292893eec.15.2026.12.18.21.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:41:51 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: subscribe digest
Date: Sat, 19 Dec 2026 05:41:51 +0000
Message-ID: <20261219054129.4004-1-ylh440104@gmail.com>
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
